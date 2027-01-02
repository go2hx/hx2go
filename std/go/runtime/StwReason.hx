package go.runtime;

@:forward
@:go.Type({ name: "stwReason", instanceName: "runtime.stwReason", imports: ["runtime"] })
extern abstract StwReason(_StwReason) from _StwReason to _StwReason {

    @:from static extern inline function fromBasic(value: go.UInt8): StwReason {
        return _StwReasonConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): StwReason {
        return _StwReasonConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: StwReason, b: StwReason): StwReason {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: StwReason, b: StwReason): StwReason {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: StwReason, b: StwReason): StwReason {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: StwReason, b: StwReason): StwReason {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: StwReason, b: StwReason): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: StwReason, b: StwReason): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: StwReason, b: StwReason): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: StwReason, b: StwReason): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: StwReason, b: StwReason): StwReason {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: StwReason, b: StwReason): StwReason {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: StwReason, b: StwReason): StwReason {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: StwReason, b: StwReason): StwReason {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "stwReason", instanceName: "runtime.stwReason", imports: ["runtime"] })
private extern class _StwReason {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "runtime", instanceName: "runtime.runtime", imports: ["runtime"] })
private extern class _StwReasonConv {

    @:pure @:native("stwReason") static function of<T>(value: T): _StwReason;

}