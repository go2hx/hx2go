package go.crypto.x509;

@:forward
@:go.Type({ name: "SignatureAlgorithm", instanceName: "x509.SignatureAlgorithm", imports: ["crypto/x509"] })
extern abstract SignatureAlgorithm(_SignatureAlgorithm) from _SignatureAlgorithm to _SignatureAlgorithm {

    @:from static extern inline function fromBasic(value: go.GoInt): SignatureAlgorithm {
        return _SignatureAlgorithmConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): SignatureAlgorithm {
        return _SignatureAlgorithmConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: SignatureAlgorithm, b: SignatureAlgorithm): SignatureAlgorithm {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: SignatureAlgorithm, b: SignatureAlgorithm): SignatureAlgorithm {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: SignatureAlgorithm, b: SignatureAlgorithm): SignatureAlgorithm {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: SignatureAlgorithm, b: SignatureAlgorithm): SignatureAlgorithm {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: SignatureAlgorithm, b: SignatureAlgorithm): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: SignatureAlgorithm, b: SignatureAlgorithm): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: SignatureAlgorithm, b: SignatureAlgorithm): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: SignatureAlgorithm, b: SignatureAlgorithm): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: SignatureAlgorithm, b: SignatureAlgorithm): SignatureAlgorithm {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: SignatureAlgorithm, b: SignatureAlgorithm): SignatureAlgorithm {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: SignatureAlgorithm, b: SignatureAlgorithm): SignatureAlgorithm {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: SignatureAlgorithm, b: SignatureAlgorithm): SignatureAlgorithm {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "SignatureAlgorithm", instanceName: "x509.SignatureAlgorithm", imports: ["crypto/x509"] })
private extern class _SignatureAlgorithm {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "x509", instanceName: "x509.x509", imports: ["crypto/x509"] })
private extern class _SignatureAlgorithmConv {

    @:pure @:native("SignatureAlgorithm") static function of<T>(value: T): _SignatureAlgorithm;

}