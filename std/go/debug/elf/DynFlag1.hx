package go.debug.elf;

/**
    DT_FLAGS_1 values.
**/
@:forward
@:go.Type({ name: "DynFlag1", instanceName: "elf.DynFlag1", imports: ["debug/elf"] })
extern abstract DynFlag1(_DynFlag1) from _DynFlag1 to _DynFlag1 {

    @:from static extern inline function fromBasic(value: go.UInt32): DynFlag1 {
        return _DynFlag1Conv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): DynFlag1 {
        return _DynFlag1Conv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
    }

    @:op(A + B) static extern inline function add(a: DynFlag1, b: DynFlag1): DynFlag1 {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: DynFlag1, b: DynFlag1): DynFlag1 {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: DynFlag1, b: DynFlag1): DynFlag1 {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: DynFlag1, b: DynFlag1): DynFlag1 {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: DynFlag1, b: DynFlag1): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: DynFlag1, b: DynFlag1): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: DynFlag1, b: DynFlag1): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: DynFlag1, b: DynFlag1): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: DynFlag1, b: DynFlag1): DynFlag1 {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: DynFlag1, b: DynFlag1): DynFlag1 {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: DynFlag1, b: DynFlag1): DynFlag1 {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: DynFlag1, b: DynFlag1): DynFlag1 {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "DynFlag1", instanceName: "elf.DynFlag1", imports: ["debug/elf"] })
private extern class _DynFlag1 {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _DynFlag1Conv {

    @:pure @:native("DynFlag1") static function of<T>(value: T): _DynFlag1;

}