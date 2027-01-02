package go.crypto.tls;

@:forward
@:go.Type({ name: "alert", instanceName: "tls.alert", imports: ["crypto/tls"] })
extern abstract Alert(_Alert) from _Alert to _Alert {

    @:from static extern inline function fromBasic(value: go.UInt8): Alert {
        return _AlertConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Alert {
        return _AlertConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Alert, b: Alert): Alert {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Alert, b: Alert): Alert {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Alert, b: Alert): Alert {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Alert, b: Alert): Alert {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Alert, b: Alert): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Alert, b: Alert): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Alert, b: Alert): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Alert, b: Alert): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Alert, b: Alert): Alert {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Alert, b: Alert): Alert {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Alert, b: Alert): Alert {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Alert, b: Alert): Alert {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "alert", instanceName: "tls.alert", imports: ["crypto/tls"] })
private extern class _Alert {

    @:native("Error") function error(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "tls", instanceName: "tls.tls", imports: ["crypto/tls"] })
private extern class _AlertConv {

    @:pure @:native("alert") static function of<T>(value: T): _Alert;

}