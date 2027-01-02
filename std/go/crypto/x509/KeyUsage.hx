package go.crypto.x509;

/**
    KeyUsage represents the set of actions that are valid for a given key. It's
    a bitmap of the KeyUsage* constants.
**/
@:forward
@:go.Type({ name: "KeyUsage", instanceName: "x509.KeyUsage", imports: ["crypto/x509"] })
extern abstract KeyUsage(_KeyUsage) from _KeyUsage to _KeyUsage {

    @:from static extern inline function fromBasic(value: go.GoInt): KeyUsage {
        return _KeyUsageConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): KeyUsage {
        return _KeyUsageConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: KeyUsage, b: KeyUsage): KeyUsage {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: KeyUsage, b: KeyUsage): KeyUsage {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: KeyUsage, b: KeyUsage): KeyUsage {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: KeyUsage, b: KeyUsage): KeyUsage {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: KeyUsage, b: KeyUsage): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: KeyUsage, b: KeyUsage): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: KeyUsage, b: KeyUsage): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: KeyUsage, b: KeyUsage): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: KeyUsage, b: KeyUsage): KeyUsage {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: KeyUsage, b: KeyUsage): KeyUsage {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: KeyUsage, b: KeyUsage): KeyUsage {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: KeyUsage, b: KeyUsage): KeyUsage {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "KeyUsage", instanceName: "x509.KeyUsage", imports: ["crypto/x509"] })
private extern class _KeyUsage {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "x509", instanceName: "x509.x509", imports: ["crypto/x509"] })
private extern class _KeyUsageConv {

    @:pure @:native("KeyUsage") static function of<T>(value: T): _KeyUsage;

}