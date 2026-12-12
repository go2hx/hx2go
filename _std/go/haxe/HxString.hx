package go.haxe;

import go.Strings;
import go.unicode.Utf8;

class HxString {
    // TODO: remove comment, templ
    public static function toUpperCase(s: String):String {
        return Strings.toUpper(s);
    }

    public static function toLowerCase(s: String):String {
        return Strings.toLower(s);
    }

    public static inline function concat(a:String, b:String):String {
        return go.Syntax.code("HxStringConcat({0},{1})", a, b);
    }

    public static function charAt(s: String, index:Int): String {
        var v = charCodeAt(s, index);
        if (v == null) {
            return "";
        }

        return fromCharCode(v); 
    }

    public static function charCodeAt(s: String, index: Int): Null<Int> {
        if (index < 0) {
            return null;
        }

        var i = 0; // position in bytes
        var j = 0; // position in runes/code-points
        var iLen:Int = cast go.Syntax.code("len({0})", s);
        while (i < iLen) {
            if (j == index) {
                var v = Utf8.decodeRuneInString(Syntax.code("{0}[{1}:]", s, i));
                return v.size == 0 ? null : v.r;
            }

            var b:Int = Syntax.code("int32({0}[{1}])", s, i);
            i += if (b < 0x80) 1 else if (b < 0xE0) 2 else if (b < 0xF0) 3 else 4;
            j++;
        }

        return null;
    }

    public static function indexOf(s: String, str:String, ?startIndex:Int):Int {
        var s:Slice<Rune> = cast s;
        var str:Slice<Rune> = cast str;

        var len = s.length - str.length + 1;
        startIndex = startIndex ?? 0;

        if (startIndex < 0) {
            startIndex = 0;
        }

        if (str.length == 0) {
            return startIndex > s.length ? s.length : startIndex;
        }

        // If startIndex exceeds this.length, -1 is returned.
        if (startIndex >= s.length) {
            return -1;
        }

        if (len < 0) {
            return -1; 
        }

        for (i in startIndex...len) {
            if (s[i] != str[0]) {
                continue;
            }
            if (Slices.equal(s.slice(i, i + str.length), str)) {
                return i;
            }
        }
        return -1;
    }
    public static function lastIndexOf(s:String, str:String, ?startIndex:Int):Int {
        var r:Slice<Rune> = cast s;
        var n:Slice<Rune> = cast str;

        var i = r.length - n.length;
        if (startIndex != null && startIndex < i) {
            i = startIndex < 0 ? 0 : startIndex;
        }

        while (i >= 0) {
            if (Slices.equal(r.slice(i, i + n.length), n)) {
                return i;
            }

            i--;
        }

        return -1;
    }

    public static function split(s: String, delimiter:String):Array<String> {
        var x = Strings.split(s, delimiter);
        return x;
    }
    public static function substr(s: String, pos:Int, ?len:Int):String {
		var sLen = s.length; // length in runes/code-points is very expensive to compute repeatedly
        if (pos > sLen) {
            return "";
        }
        var startIndex = if (pos < 0) {
            // If pos is negative, its value is calculated from the end of s String by s.length + pos. 
            sLen + pos;
        }else{
            pos;
        }
        // If s yields a negative value, 0 is used instead.
        if (startIndex < 0)
            startIndex = 0;
        var end = if (len != null) {
            startIndex + len;
        }else{
            sLen;
        }

        // if len is negative
        if (len != null && len < 0) {
            end = sLen + len;
        }

        // If the calculated position + len exceeds s.length, the characters from that position to the end of s String are returned.
        if (end > sLen)
            end = sLen;

        if (end <= startIndex) {
            return "";
        }

        return Syntax.code("string(([]rune)({0})[{1}:{2}])", s, startIndex, (end : Int));
    }
    public static function substring(s: String, startIndex:Int, ?endIndex:Int):String {
		var sLen = s.length; // length in runes/code-points is very expensive to compute repeatedly

        if (endIndex == null)
            endIndex = sLen;

        // If startIndex or endIndex are negative, 0 is used instead.
        if (startIndex < 0)
            startIndex = 0;
        if (endIndex < 0)
            endIndex = 0;
        // If startIndex exceeds endIndex, they are swapped.
        if (startIndex > endIndex) {
            var tmp = endIndex;
            endIndex = startIndex;
            startIndex = tmp;
        }
        // If the (possibly swapped) endIndex is omitted or exceeds s.length, s.length is used instead.
        if (endIndex > sLen)
            endIndex = sLen;
        // If the (possibly swapped) startIndex exceeds s.length, the empty String "" is returned.
        if (startIndex > sLen)
            return "";
        return Syntax.code("string(([]rune)({0})[{1}:{2}])", s, startIndex, (endIndex : Int));
    }    
    @:pure public static function toString(s:String):String {
        return s;
    }
    @:pure public static function fromCharCode(code:Int):String {
        return Syntax.code("string(rune({0}))", code);
    }
}