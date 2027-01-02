package go.crypto.tls;

/**
    ClientAuthType declares the policy the server will follow for
    TLS Client Authentication.
**/
@:forward
@:go.Type({ name: "ClientAuthType", instanceName: "tls.ClientAuthType", imports: ["crypto/tls"] })
extern abstract ClientAuthType(_ClientAuthType) from _ClientAuthType to _ClientAuthType {

    @:from static extern inline function fromBasic(value: go.GoInt): ClientAuthType {
        return _ClientAuthTypeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): ClientAuthType {
        return _ClientAuthTypeConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: ClientAuthType, b: ClientAuthType): ClientAuthType {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: ClientAuthType, b: ClientAuthType): ClientAuthType {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: ClientAuthType, b: ClientAuthType): ClientAuthType {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: ClientAuthType, b: ClientAuthType): ClientAuthType {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: ClientAuthType, b: ClientAuthType): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: ClientAuthType, b: ClientAuthType): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: ClientAuthType, b: ClientAuthType): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: ClientAuthType, b: ClientAuthType): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: ClientAuthType, b: ClientAuthType): ClientAuthType {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: ClientAuthType, b: ClientAuthType): ClientAuthType {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: ClientAuthType, b: ClientAuthType): ClientAuthType {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: ClientAuthType, b: ClientAuthType): ClientAuthType {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "ClientAuthType", instanceName: "tls.ClientAuthType", imports: ["crypto/tls"] })
private extern class _ClientAuthType {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "tls", instanceName: "tls.tls", imports: ["crypto/tls"] })
private extern class _ClientAuthTypeConv {

    @:pure @:native("ClientAuthType") static function of<T>(value: T): _ClientAuthType;

}