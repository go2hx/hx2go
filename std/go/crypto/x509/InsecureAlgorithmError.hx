package go.crypto.x509;

/**
    An InsecureAlgorithmError indicates that the [SignatureAlgorithm] used to
    generate the signature is not secure, and the signature has been rejected.
**/
@:forward
@:go.Type({ name: "InsecureAlgorithmError", instanceName: "x509.InsecureAlgorithmError", imports: ["crypto/x509"] })
extern abstract InsecureAlgorithmError(_InsecureAlgorithmError) from _InsecureAlgorithmError to _InsecureAlgorithmError {

    @:from static extern inline function fromBasic(value: go.GoInt): InsecureAlgorithmError {
        return _InsecureAlgorithmErrorConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): InsecureAlgorithmError {
        return _InsecureAlgorithmErrorConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: InsecureAlgorithmError, b: InsecureAlgorithmError): InsecureAlgorithmError {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: InsecureAlgorithmError, b: InsecureAlgorithmError): InsecureAlgorithmError {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: InsecureAlgorithmError, b: InsecureAlgorithmError): InsecureAlgorithmError {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: InsecureAlgorithmError, b: InsecureAlgorithmError): InsecureAlgorithmError {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: InsecureAlgorithmError, b: InsecureAlgorithmError): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: InsecureAlgorithmError, b: InsecureAlgorithmError): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: InsecureAlgorithmError, b: InsecureAlgorithmError): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: InsecureAlgorithmError, b: InsecureAlgorithmError): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: InsecureAlgorithmError, b: InsecureAlgorithmError): InsecureAlgorithmError {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: InsecureAlgorithmError, b: InsecureAlgorithmError): InsecureAlgorithmError {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: InsecureAlgorithmError, b: InsecureAlgorithmError): InsecureAlgorithmError {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: InsecureAlgorithmError, b: InsecureAlgorithmError): InsecureAlgorithmError {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "InsecureAlgorithmError", instanceName: "x509.InsecureAlgorithmError", imports: ["crypto/x509"] })
private extern class _InsecureAlgorithmError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "x509", instanceName: "x509.x509", imports: ["crypto/x509"] })
private extern class _InsecureAlgorithmErrorConv {

    @:pure @:native("InsecureAlgorithmError") static function of<T>(value: T): _InsecureAlgorithmError;

}