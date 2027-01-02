package go.runtime;

@:forward
@:go.Type({ name: "waitReason", instanceName: "runtime.waitReason", imports: ["runtime"] })
extern abstract WaitReason(_WaitReason) from _WaitReason to _WaitReason {

    @:from static extern inline function fromBasic(value: go.UInt8): WaitReason {
        return _WaitReasonConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): WaitReason {
        return _WaitReasonConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: WaitReason, b: WaitReason): WaitReason {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: WaitReason, b: WaitReason): WaitReason {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: WaitReason, b: WaitReason): WaitReason {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: WaitReason, b: WaitReason): WaitReason {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: WaitReason, b: WaitReason): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: WaitReason, b: WaitReason): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: WaitReason, b: WaitReason): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: WaitReason, b: WaitReason): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: WaitReason, b: WaitReason): WaitReason {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: WaitReason, b: WaitReason): WaitReason {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: WaitReason, b: WaitReason): WaitReason {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: WaitReason, b: WaitReason): WaitReason {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "waitReason", instanceName: "runtime.waitReason", imports: ["runtime"] })
private extern class _WaitReason {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "runtime", instanceName: "runtime.runtime", imports: ["runtime"] })
private extern class _WaitReasonConv {

    @:pure @:native("waitReason") static function of<T>(value: T): _WaitReason;

}