package go.debug.elf;

/**
    DT_FLAGS values.
**/
@:forward
@:go.Type({ name: "DynFlag", instanceName: "elf.DynFlag", imports: ["debug/elf"] })
extern abstract DynFlag(_DynFlag) from _DynFlag to _DynFlag {

    @:from static extern inline function fromBasic(value: go.GoInt): DynFlag {
        return _DynFlagConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): DynFlag {
        return _DynFlagConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: DynFlag, b: DynFlag): DynFlag {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: DynFlag, b: DynFlag): DynFlag {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: DynFlag, b: DynFlag): DynFlag {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: DynFlag, b: DynFlag): DynFlag {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: DynFlag, b: DynFlag): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: DynFlag, b: DynFlag): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: DynFlag, b: DynFlag): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: DynFlag, b: DynFlag): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: DynFlag, b: DynFlag): DynFlag {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: DynFlag, b: DynFlag): DynFlag {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: DynFlag, b: DynFlag): DynFlag {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: DynFlag, b: DynFlag): DynFlag {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "DynFlag", instanceName: "elf.DynFlag", imports: ["debug/elf"] })
private extern class _DynFlag {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _DynFlagConv {

    @:pure @:native("DynFlag") static function of<T>(value: T): _DynFlag;

}