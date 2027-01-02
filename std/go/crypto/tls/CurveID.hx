package go.crypto.tls;

/**
    CurveID is the type of a TLS identifier for a key exchange mechanism. See
    https://www.iana.org/assignments/tls-parameters/tls-parameters.xml#tls-parameters-8.
    
    In TLS 1.2, this registry used to support only elliptic curves. In TLS 1.3,
    it was extended to other groups and renamed NamedGroup. See RFC 8446, Section
    4.2.7. It was then also extended to other mechanisms, such as hybrid
    post-quantum KEMs.
**/
@:forward
@:go.Type({ name: "CurveID", instanceName: "tls.CurveID", imports: ["crypto/tls"] })
extern abstract CurveID(_CurveID) from _CurveID to _CurveID {

    @:from static extern inline function fromBasic(value: go.UInt16): CurveID {
        return _CurveIDConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): CurveID {
        return _CurveIDConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt16 {
        return go.Syntax.code("uint16({0})", this);
    }

    @:op(A + B) static extern inline function add(a: CurveID, b: CurveID): CurveID {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: CurveID, b: CurveID): CurveID {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: CurveID, b: CurveID): CurveID {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: CurveID, b: CurveID): CurveID {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: CurveID, b: CurveID): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: CurveID, b: CurveID): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: CurveID, b: CurveID): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: CurveID, b: CurveID): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: CurveID, b: CurveID): CurveID {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: CurveID, b: CurveID): CurveID {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: CurveID, b: CurveID): CurveID {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: CurveID, b: CurveID): CurveID {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "CurveID", instanceName: "tls.CurveID", imports: ["crypto/tls"] })
private extern class _CurveID {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "tls", instanceName: "tls.tls", imports: ["crypto/tls"] })
private extern class _CurveIDConv {

    @:pure @:native("CurveID") static function of<T>(value: T): _CurveID;

}