package go.debug.elf;

/**
    Relocation types for ARM.
**/
@:forward
@:go.Type({ name: "R_ARM", instanceName: "elf.R_ARM", imports: ["debug/elf"] })
extern abstract R_ARM(_R_ARM) from _R_ARM to _R_ARM {

    @:from static extern inline function fromBasic(value: go.GoInt): R_ARM {
        return _R_ARMConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): R_ARM {
        return _R_ARMConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: R_ARM, b: R_ARM): R_ARM {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: R_ARM, b: R_ARM): R_ARM {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: R_ARM, b: R_ARM): R_ARM {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: R_ARM, b: R_ARM): R_ARM {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: R_ARM, b: R_ARM): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: R_ARM, b: R_ARM): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: R_ARM, b: R_ARM): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: R_ARM, b: R_ARM): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: R_ARM, b: R_ARM): R_ARM {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: R_ARM, b: R_ARM): R_ARM {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: R_ARM, b: R_ARM): R_ARM {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: R_ARM, b: R_ARM): R_ARM {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "R_ARM", instanceName: "elf.R_ARM", imports: ["debug/elf"] })
private extern class _R_ARM {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _R_ARMConv {

    @:pure @:native("R_ARM") static function of<T>(value: T): _R_ARM;

}