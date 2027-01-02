package go.crypto.tls;

/**
    An AlertError is a TLS alert.
    
    When using a QUIC transport, QUICConn methods will return an error
    which wraps AlertError rather than sending a TLS alert.
**/
@:forward
@:go.Type({ name: "AlertError", instanceName: "tls.AlertError", imports: ["crypto/tls"] })
extern abstract AlertError(_AlertError) from _AlertError to _AlertError {

    @:from static extern inline function fromBasic(value: go.UInt8): AlertError {
        return _AlertErrorConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): AlertError {
        return _AlertErrorConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: AlertError, b: AlertError): AlertError {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: AlertError, b: AlertError): AlertError {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: AlertError, b: AlertError): AlertError {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: AlertError, b: AlertError): AlertError {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: AlertError, b: AlertError): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: AlertError, b: AlertError): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: AlertError, b: AlertError): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: AlertError, b: AlertError): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: AlertError, b: AlertError): AlertError {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: AlertError, b: AlertError): AlertError {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: AlertError, b: AlertError): AlertError {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: AlertError, b: AlertError): AlertError {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "AlertError", instanceName: "tls.AlertError", imports: ["crypto/tls"] })
private extern class _AlertError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "tls", instanceName: "tls.tls", imports: ["crypto/tls"] })
private extern class _AlertErrorConv {

    @:pure @:native("AlertError") static function of<T>(value: T): _AlertError;

}