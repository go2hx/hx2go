package go.encoding.hex;

/**
    InvalidByteError values describe errors resulting from an invalid byte in a hex string.
**/
@:forward
@:go.Type({ name: "InvalidByteError", instanceName: "hex.InvalidByteError", imports: ["encoding/hex"] })
extern abstract InvalidByteError(_InvalidByteError) from _InvalidByteError to _InvalidByteError {

    @:from static extern inline function fromBasic(value: go.Byte): InvalidByteError {
        return _InvalidByteErrorConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): InvalidByteError {
        return _InvalidByteErrorConv.of(value);
    }

    @:to extern inline function toBasic(): go.Byte {
        return go.Syntax.code("byte({0})", this);
    }

    @:op(A + B) static extern inline function add(a: InvalidByteError, b: InvalidByteError): InvalidByteError {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: InvalidByteError, b: InvalidByteError): InvalidByteError {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: InvalidByteError, b: InvalidByteError): InvalidByteError {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: InvalidByteError, b: InvalidByteError): InvalidByteError {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: InvalidByteError, b: InvalidByteError): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: InvalidByteError, b: InvalidByteError): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: InvalidByteError, b: InvalidByteError): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: InvalidByteError, b: InvalidByteError): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: InvalidByteError, b: InvalidByteError): InvalidByteError {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: InvalidByteError, b: InvalidByteError): InvalidByteError {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: InvalidByteError, b: InvalidByteError): InvalidByteError {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: InvalidByteError, b: InvalidByteError): InvalidByteError {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "InvalidByteError", instanceName: "hex.InvalidByteError", imports: ["encoding/hex"] })
private extern class _InvalidByteError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "hex", instanceName: "hex.hex", imports: ["encoding/hex"] })
private extern class _InvalidByteErrorConv {

    @:pure @:native("InvalidByteError") static function of<T>(value: T): _InvalidByteError;

}