package go.crypto.x509;

/**
    ExtKeyUsage represents an extended set of actions that are valid for a given key.
    Each of the ExtKeyUsage* constants define a unique action.
**/
@:forward
@:go.Type({ name: "ExtKeyUsage", instanceName: "x509.ExtKeyUsage", imports: ["crypto/x509"] })
extern abstract ExtKeyUsage(_ExtKeyUsage) from _ExtKeyUsage to _ExtKeyUsage {

    @:from static extern inline function fromBasic(value: go.GoInt): ExtKeyUsage {
        return _ExtKeyUsageConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): ExtKeyUsage {
        return _ExtKeyUsageConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: ExtKeyUsage, b: ExtKeyUsage): ExtKeyUsage {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: ExtKeyUsage, b: ExtKeyUsage): ExtKeyUsage {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: ExtKeyUsage, b: ExtKeyUsage): ExtKeyUsage {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: ExtKeyUsage, b: ExtKeyUsage): ExtKeyUsage {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: ExtKeyUsage, b: ExtKeyUsage): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: ExtKeyUsage, b: ExtKeyUsage): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: ExtKeyUsage, b: ExtKeyUsage): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: ExtKeyUsage, b: ExtKeyUsage): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: ExtKeyUsage, b: ExtKeyUsage): ExtKeyUsage {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: ExtKeyUsage, b: ExtKeyUsage): ExtKeyUsage {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: ExtKeyUsage, b: ExtKeyUsage): ExtKeyUsage {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: ExtKeyUsage, b: ExtKeyUsage): ExtKeyUsage {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "ExtKeyUsage", instanceName: "x509.ExtKeyUsage", imports: ["crypto/x509"] })
private extern class _ExtKeyUsage {

    /**
        OID returns the ASN.1 object identifier of the EKU.
    **/
    @:native("OID") function OID(): (go.crypto.x509.OID);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "x509", instanceName: "x509.x509", imports: ["crypto/x509"] })
private extern class _ExtKeyUsageConv {

    @:pure @:native("ExtKeyUsage") static function of<T>(value: T): _ExtKeyUsage;

}