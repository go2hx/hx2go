package go.crypto.tls;

/**
    SignatureScheme identifies a signature algorithm supported by TLS. See
    RFC 8446, Section 4.2.3.
**/
@:forward
@:go.Type({ name: "SignatureScheme", instanceName: "tls.SignatureScheme", imports: ["crypto/tls"] })
extern abstract SignatureScheme(_SignatureScheme) from _SignatureScheme to _SignatureScheme {

    @:from static extern inline function fromBasic(value: go.UInt16): SignatureScheme {
        return _SignatureSchemeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): SignatureScheme {
        return _SignatureSchemeConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt16 {
        return go.Syntax.code("uint16({0})", this);
    }

    @:op(A + B) static extern inline function add(a: SignatureScheme, b: SignatureScheme): SignatureScheme {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: SignatureScheme, b: SignatureScheme): SignatureScheme {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: SignatureScheme, b: SignatureScheme): SignatureScheme {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: SignatureScheme, b: SignatureScheme): SignatureScheme {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: SignatureScheme, b: SignatureScheme): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: SignatureScheme, b: SignatureScheme): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: SignatureScheme, b: SignatureScheme): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: SignatureScheme, b: SignatureScheme): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: SignatureScheme, b: SignatureScheme): SignatureScheme {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: SignatureScheme, b: SignatureScheme): SignatureScheme {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: SignatureScheme, b: SignatureScheme): SignatureScheme {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: SignatureScheme, b: SignatureScheme): SignatureScheme {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "SignatureScheme", instanceName: "tls.SignatureScheme", imports: ["crypto/tls"] })
private extern class _SignatureScheme {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "tls", instanceName: "tls.tls", imports: ["crypto/tls"] })
private extern class _SignatureSchemeConv {

    @:pure @:native("SignatureScheme") static function of<T>(value: T): _SignatureScheme;

}