package go.pcre2;

#if go_pcre2
import go.Byte;
import go.Go;
import go.GoInt;
import go.Pointer;
import go.Regexp as GoRegexp;
import go.Slice;
import go.Syntax;
import go.UInt32;
import go.github_com.go_regexp.Pcre2;
import go.github_com.go_regexp.pcre2.Code;
import go.github_com.go_regexp.pcre2.MatchData;
import go.unicode.Utf8;

class Regexp {

    var pattern: String;
    var options: UInt32;
    var code: Pointer<Code>;
    var lenientCode: Pointer<Code>;

    function new(pattern: String, options: UInt32) {
        this.pattern = pattern;
        this.options = options;
        this.code = compileCode(pattern, options);
    }

    public static function compile(pattern: String, flags: String): Regexp {
        var options: UInt32 = Pcre2.PCRE2_UTF | Pcre2.PCRE2_UCP;
        if (flags.indexOf("i") != -1) options |= Pcre2.PCRE2_CASELESS;
        if (flags.indexOf("m") != -1) options |= Pcre2.PCRE2_MULTILINE;
        if (flags.indexOf("s") != -1) options |= Pcre2.PCRE2_DOTALL;

        return new Regexp(pattern, options);
    }

    public static function quoteMeta(s: String): String {
        return GoRegexp.quoteMeta(s);
    }

    public function findStringSubmatchIndex(s: String, start: GoInt = 0): Slice<GoInt> {
        return exec(s, start, Utf8.validString(s), Pcre2.newMatchData(code));
    }

    public function findAllStringSubmatchIndex(s: String, n: GoInt): Slice<Slice<GoInt>> {
        var subject: Slice<Byte> = s;
        var valid = Utf8.validString(s);
        var data = Pcre2.newMatchData(code);
        var matches = new Slice<Slice<GoInt>>(0);
        var pos: GoInt = 0;

        while (n < 0 || matches.length < n) {
            var idx = exec(subject, pos, valid, data);
            if (idx == null) {
                break;
            }

            matches = matches.append(idx);
            pos = idx[1];

            if (idx[0] == idx[1]) {
                if (pos == subject.length) {
                    break;
                }
                pos += Utf8.decodeRune(subject.slice(pos)).size;
            }
        }

        return matches;
    }

    public function split(s: String, n: GoInt): Slice<String> {
        var parts = new Slice<String>(0);
        var pos: GoInt = 0;

        for (idx in findAllStringSubmatchIndex(s, n < 0 ? n : n - 1)) {
            parts = parts.append(sub(s, pos, idx[0]));
            pos = idx[1];
        }

        return parts.append(sub(s, pos, Go.len(s)));
    }

    public function replaceAllString(s: String, by: String): String {
        var dst = new Slice<Byte>(0);
        var pos: GoInt = 0;

        for (idx in findAllStringSubmatchIndex(s, -1)) {
            dst = expandString(appendString(dst, sub(s, pos, idx[0])), by, s, idx);
            pos = idx[1];
        }

        return Go.string(appendString(dst, sub(s, pos, Go.len(s))));
    }

    public function expandString(dst: Slice<Byte>, template: String, s: String, idx: Slice<GoInt>): Slice<Byte> {
        var t: Slice<Byte> = template;
        var i = 0;

        while (i < t.length) {
            var next: Int = t[i] == "$".code && i + 1 < t.length ? t[i + 1] : 0;
            var group = next - "0".code;

            if (next == "$".code) {
                dst = dst.append(t[i]);
                i += 2;
            } else if (group >= 1 && group <= 9 && group * 2 < idx.length) {
                if (idx[group * 2] >= 0) {
                    dst = appendString(dst, sub(s, idx[group * 2], idx[group * 2 + 1]));
                }
                i += 2;
            } else {
                dst = dst.append(t[i]);
                i++;
            }
        }

        return dst;
    }

    static function compileCode(pattern: String, options: UInt32): Pointer<Code> {
        var res = Pcre2.compile(pattern, options, Pointer.nullPtr());
        if (res.code == null) {
            var offset: GoInt = Go.int(res.erroroffset);
            throw 'EReg invalid pattern "$pattern": ${Pcre2.getErrorMessage(res.errorcode)} at offset $offset';
        }

        return res.code;
    }

    function exec(subject: Slice<Byte>, start: GoInt, valid: Bool, data: Pointer<MatchData>): Slice<GoInt> {
        if (!valid && lenientCode == null) {
            lenientCode = compileCode(pattern, options | Pcre2.PCRE2_MATCH_INVALID_UTF);
        }

        var rc = Pcre2.match(valid ? code : lenientCode, subject, Go.uint64(start), valid ? Pcre2.PCRE2_NO_UTF_CHECK : 0, data, Pointer.nullPtr());
        if (rc == Pcre2.PCRE2_ERROR_NOMATCH) {
            return null;
        }

        if (rc < 0) {
            throw 'EReg match failed: ${Pcre2.getErrorMessage(rc)}';
        }

        var offsets = data.ovector();
        var idx = new Slice<GoInt>(offsets.length);
        for (i in 0...offsets.length) {
            idx[i] = Go.int(offsets[i]);
        }

        return idx;
    }

    static inline function sub(s: String, a: GoInt, b: GoInt): String {
        return Syntax.code("{0}[{1}:{2}]", s, a, b);
    }

    static inline function appendString(dst: Slice<Byte>, s: String): Slice<Byte> {
        return Syntax.code("append({0}, {1}...)", dst, s);
    }

}
#end