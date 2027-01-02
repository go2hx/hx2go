package go.mime;

/**
    A WordEncoder is an RFC 2047 encoded-word encoder.
**/
@:forward
@:go.Type({ name: "WordEncoder", instanceName: "mime.WordEncoder", imports: ["mime"] })
extern abstract WordEncoder(_WordEncoder) from _WordEncoder to _WordEncoder {

    @:from static extern inline function fromBasic(value: go.Byte): WordEncoder {
        return _WordEncoderConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): WordEncoder {
        return _WordEncoderConv.of(value);
    }

    @:to extern inline function toBasic(): go.Byte {
        return go.Syntax.code("byte({0})", this);
    }

    @:op(A + B) static extern inline function add(a: WordEncoder, b: WordEncoder): WordEncoder {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: WordEncoder, b: WordEncoder): WordEncoder {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: WordEncoder, b: WordEncoder): WordEncoder {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: WordEncoder, b: WordEncoder): WordEncoder {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: WordEncoder, b: WordEncoder): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: WordEncoder, b: WordEncoder): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: WordEncoder, b: WordEncoder): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: WordEncoder, b: WordEncoder): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: WordEncoder, b: WordEncoder): WordEncoder {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: WordEncoder, b: WordEncoder): WordEncoder {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: WordEncoder, b: WordEncoder): WordEncoder {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: WordEncoder, b: WordEncoder): WordEncoder {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "WordEncoder", instanceName: "mime.WordEncoder", imports: ["mime"] })
private extern class _WordEncoder {

    /**
        Encode returns the encoded-word form of s. If s is ASCII without special
        characters, it is returned unchanged. The provided charset is the IANA
        charset name of s. It is case insensitive.
    **/
    @:native("Encode") function encode(charset: String, s: String): (String);

}

@:go.Type({ name: "mime", instanceName: "mime.mime", imports: ["mime"] })
private extern class _WordEncoderConv {

    @:pure @:native("WordEncoder") static function of<T>(value: T): _WordEncoder;

}