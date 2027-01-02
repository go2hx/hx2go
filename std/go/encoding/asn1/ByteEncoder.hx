package go.encoding.asn1;

@:forward
@:go.Type({ name: "byteEncoder", instanceName: "asn1.byteEncoder", imports: ["encoding/asn1"] })
extern abstract ByteEncoder(_ByteEncoder) from _ByteEncoder to _ByteEncoder {

    @:from static extern inline function fromBasic(value: go.Byte): ByteEncoder {
        return _ByteEncoderConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): ByteEncoder {
        return _ByteEncoderConv.of(value);
    }

    @:to extern inline function toBasic(): go.Byte {
        return go.Syntax.code("byte({0})", this);
    }

    @:op(A + B) static extern inline function add(a: ByteEncoder, b: ByteEncoder): ByteEncoder {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: ByteEncoder, b: ByteEncoder): ByteEncoder {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: ByteEncoder, b: ByteEncoder): ByteEncoder {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: ByteEncoder, b: ByteEncoder): ByteEncoder {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: ByteEncoder, b: ByteEncoder): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: ByteEncoder, b: ByteEncoder): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: ByteEncoder, b: ByteEncoder): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: ByteEncoder, b: ByteEncoder): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: ByteEncoder, b: ByteEncoder): ByteEncoder {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: ByteEncoder, b: ByteEncoder): ByteEncoder {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: ByteEncoder, b: ByteEncoder): ByteEncoder {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: ByteEncoder, b: ByteEncoder): ByteEncoder {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "byteEncoder", instanceName: "asn1.byteEncoder", imports: ["encoding/asn1"] })
private extern class _ByteEncoder {

    @:native("Encode") function encode(dst: go.Slice<go.Byte>): Void;
    @:native("Len") function len(): (go.GoInt);

}

@:go.Type({ name: "asn1", instanceName: "asn1.asn1", imports: ["encoding/asn1"] })
private extern class _ByteEncoderConv {

    @:pure @:native("byteEncoder") static function of<T>(value: T): _ByteEncoder;

}