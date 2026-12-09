package go.haxe;

import go.Strings;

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
        return Syntax.code("hxStringCharCodeAt({0}, {1})", s, index);
    }

    public static function indexOf(s: String, str: String, ?startIndex: Int): Int {
        if (startIndex == null) {
            return Syntax.code("hxStringIndexOf({0}, {1})", s, str);
        }

        return Syntax.code("hxStringIndexOfFrom({0}, {1}, {2})", s, str, (startIndex : Int));
    }

    public static function lastIndexOf(s: String, str: String, ?startIndex: Int): Int {
        if (startIndex == null) {
            return Syntax.code("hxStringLastIndexOf({0}, {1})", s, str);
        }

        return Syntax.code("hxStringLastIndexOfFrom({0}, {1}, {2})", s, str, (startIndex : Int));
    }

    public static function split(s: String, delimiter:String):Array<String> {
        var x = Strings.split(s, delimiter);
        return x;
    }
    public static function substr(s: String, pos:Int, ?len:Int):String {
        if (pos >= 0) {
            if (len == null) {
                return Syntax.code("hxStringFrom({0}, {1})", s, pos);
            }

            if (len >= 0) {
                return Syntax.code("hxStringRange({0}, {1}, {2})", s, pos, (len : Int));
            }
        }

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
        // If startIndex or endIndex are negative, 0 is used instead.
        if (startIndex < 0)
            startIndex = 0;
        if (endIndex == null)
            return Syntax.code("hxStringFrom({0}, {1})", s, startIndex);

        var end: Int = endIndex;
        if (end < 0)
            end = 0;
        // If startIndex exceeds endIndex, they are swapped.
        if (startIndex > end) {
            var tmp = end;
            end = startIndex;
            startIndex = tmp;
        }
        return Syntax.code("hxStringRange({0}, {1}, {2})", s, startIndex, end - startIndex);
    }
    @:pure public static function toString(s:String):String {
        return s;
    }
    @:pure public static function fromCharCode(code:Int):String {
        return Syntax.code("string(rune({0}))", code);
    }
}