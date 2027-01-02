package go.encoding.asn1;

@:forward
@:go.Type({ name: "int64Encoder", instanceName: "asn1.int64Encoder", imports: ["encoding/asn1"] })
extern abstract Int64Encoder(_Int64Encoder) from _Int64Encoder to _Int64Encoder {

    @:from static extern inline function fromBasic(value: go.Int64): Int64Encoder {
        return _Int64EncoderConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Int64Encoder {
        return _Int64EncoderConv.of(value);
    }

    @:to extern inline function toBasic(): go.Int64 {
        return go.Syntax.code("int64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Int64Encoder, b: Int64Encoder): Int64Encoder {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Int64Encoder, b: Int64Encoder): Int64Encoder {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Int64Encoder, b: Int64Encoder): Int64Encoder {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Int64Encoder, b: Int64Encoder): Int64Encoder {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Int64Encoder, b: Int64Encoder): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Int64Encoder, b: Int64Encoder): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Int64Encoder, b: Int64Encoder): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Int64Encoder, b: Int64Encoder): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Int64Encoder, b: Int64Encoder): Int64Encoder {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Int64Encoder, b: Int64Encoder): Int64Encoder {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Int64Encoder, b: Int64Encoder): Int64Encoder {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Int64Encoder, b: Int64Encoder): Int64Encoder {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "int64Encoder", instanceName: "asn1.int64Encoder", imports: ["encoding/asn1"] })
private extern class _Int64Encoder {

    @:native("Encode") function encode(dst: go.Slice<go.Byte>): Void;
    @:native("Len") function len(): (go.GoInt);

}

@:go.Type({ name: "asn1", instanceName: "asn1.asn1", imports: ["encoding/asn1"] })
private extern class _Int64EncoderConv {

    @:pure @:native("int64Encoder") static function of<T>(value: T): _Int64Encoder;

}