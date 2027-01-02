package go.slices;

@:forward
@:go.Type({ name: "xorshift", instanceName: "slices.xorshift", imports: ["slices"] })
extern abstract Xorshift(_Xorshift) from _Xorshift to _Xorshift {

    @:from static extern inline function fromBasic(value: go.UInt64): Xorshift {
        return _XorshiftConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Xorshift {
        return _XorshiftConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt64 {
        return go.Syntax.code("uint64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Xorshift, b: Xorshift): Xorshift {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Xorshift, b: Xorshift): Xorshift {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Xorshift, b: Xorshift): Xorshift {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Xorshift, b: Xorshift): Xorshift {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Xorshift, b: Xorshift): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Xorshift, b: Xorshift): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Xorshift, b: Xorshift): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Xorshift, b: Xorshift): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Xorshift, b: Xorshift): Xorshift {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Xorshift, b: Xorshift): Xorshift {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Xorshift, b: Xorshift): Xorshift {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Xorshift, b: Xorshift): Xorshift {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "xorshift", instanceName: "slices.xorshift", imports: ["slices"] })
private extern class _Xorshift {

    @:native("Next") function next(): (go.UInt64);

}

@:go.Type({ name: "slices", instanceName: "slices.slices", imports: ["slices"] })
private extern class _XorshiftConv {

    @:pure @:native("xorshift") static function of<T>(value: T): _Xorshift;

}