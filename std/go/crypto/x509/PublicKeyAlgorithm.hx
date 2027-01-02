package go.crypto.x509;

@:forward
@:go.Type({ name: "PublicKeyAlgorithm", instanceName: "x509.PublicKeyAlgorithm", imports: ["crypto/x509"] })
extern abstract PublicKeyAlgorithm(_PublicKeyAlgorithm) from _PublicKeyAlgorithm to _PublicKeyAlgorithm {

    @:from static extern inline function fromBasic(value: go.GoInt): PublicKeyAlgorithm {
        return _PublicKeyAlgorithmConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): PublicKeyAlgorithm {
        return _PublicKeyAlgorithmConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: PublicKeyAlgorithm, b: PublicKeyAlgorithm): PublicKeyAlgorithm {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: PublicKeyAlgorithm, b: PublicKeyAlgorithm): PublicKeyAlgorithm {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: PublicKeyAlgorithm, b: PublicKeyAlgorithm): PublicKeyAlgorithm {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: PublicKeyAlgorithm, b: PublicKeyAlgorithm): PublicKeyAlgorithm {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: PublicKeyAlgorithm, b: PublicKeyAlgorithm): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: PublicKeyAlgorithm, b: PublicKeyAlgorithm): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: PublicKeyAlgorithm, b: PublicKeyAlgorithm): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: PublicKeyAlgorithm, b: PublicKeyAlgorithm): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: PublicKeyAlgorithm, b: PublicKeyAlgorithm): PublicKeyAlgorithm {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: PublicKeyAlgorithm, b: PublicKeyAlgorithm): PublicKeyAlgorithm {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: PublicKeyAlgorithm, b: PublicKeyAlgorithm): PublicKeyAlgorithm {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: PublicKeyAlgorithm, b: PublicKeyAlgorithm): PublicKeyAlgorithm {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "PublicKeyAlgorithm", instanceName: "x509.PublicKeyAlgorithm", imports: ["crypto/x509"] })
private extern class _PublicKeyAlgorithm {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "x509", instanceName: "x509.x509", imports: ["crypto/x509"] })
private extern class _PublicKeyAlgorithmConv {

    @:pure @:native("PublicKeyAlgorithm") static function of<T>(value: T): _PublicKeyAlgorithm;

}