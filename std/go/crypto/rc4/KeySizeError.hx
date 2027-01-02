package go.crypto.rc4;

@:forward
@:go.Type({ name: "KeySizeError", instanceName: "rc4.KeySizeError", imports: ["crypto/rc4"] })
extern abstract KeySizeError(_KeySizeError) from _KeySizeError to _KeySizeError {

    @:from static extern inline function fromBasic(value: go.GoInt): KeySizeError {
        return _KeySizeErrorConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): KeySizeError {
        return _KeySizeErrorConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: KeySizeError, b: KeySizeError): KeySizeError {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: KeySizeError, b: KeySizeError): KeySizeError {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: KeySizeError, b: KeySizeError): KeySizeError {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: KeySizeError, b: KeySizeError): KeySizeError {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: KeySizeError, b: KeySizeError): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: KeySizeError, b: KeySizeError): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: KeySizeError, b: KeySizeError): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: KeySizeError, b: KeySizeError): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: KeySizeError, b: KeySizeError): KeySizeError {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: KeySizeError, b: KeySizeError): KeySizeError {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: KeySizeError, b: KeySizeError): KeySizeError {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: KeySizeError, b: KeySizeError): KeySizeError {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "KeySizeError", instanceName: "rc4.KeySizeError", imports: ["crypto/rc4"] })
private extern class _KeySizeError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "rc4", instanceName: "rc4.rc4", imports: ["crypto/rc4"] })
private extern class _KeySizeErrorConv {

    @:pure @:native("KeySizeError") static function of<T>(value: T): _KeySizeError;

}