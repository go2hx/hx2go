package go.runtime;

@:forward
@:go.Type({ name: "lockRank", instanceName: "runtime.lockRank", imports: ["runtime"] })
extern abstract LockRank(_LockRank) from _LockRank to _LockRank {

    @:from static extern inline function fromBasic(value: go.Int64): LockRank {
        return _LockRankConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): LockRank {
        return _LockRankConv.of(value);
    }

    @:to extern inline function toBasic(): go.Int64 {
        return go.Syntax.code("int64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: LockRank, b: LockRank): LockRank {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: LockRank, b: LockRank): LockRank {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: LockRank, b: LockRank): LockRank {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: LockRank, b: LockRank): LockRank {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: LockRank, b: LockRank): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: LockRank, b: LockRank): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: LockRank, b: LockRank): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: LockRank, b: LockRank): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: LockRank, b: LockRank): LockRank {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: LockRank, b: LockRank): LockRank {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: LockRank, b: LockRank): LockRank {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: LockRank, b: LockRank): LockRank {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "lockRank", instanceName: "runtime.lockRank", imports: ["runtime"] })
private extern class _LockRank {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "runtime", instanceName: "runtime.runtime", imports: ["runtime"] })
private extern class _LockRankConv {

    @:pure @:native("lockRank") static function of<T>(value: T): _LockRank;

}