package go.debug.elf;

/**
    Relocation types for MIPS.
**/
@:forward
@:go.Type({ name: "R_MIPS", instanceName: "elf.R_MIPS", imports: ["debug/elf"] })
extern abstract R_MIPS(_R_MIPS) from _R_MIPS to _R_MIPS {

    @:from static extern inline function fromBasic(value: go.GoInt): R_MIPS {
        return _R_MIPSConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): R_MIPS {
        return _R_MIPSConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: R_MIPS, b: R_MIPS): R_MIPS {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: R_MIPS, b: R_MIPS): R_MIPS {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: R_MIPS, b: R_MIPS): R_MIPS {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: R_MIPS, b: R_MIPS): R_MIPS {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: R_MIPS, b: R_MIPS): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: R_MIPS, b: R_MIPS): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: R_MIPS, b: R_MIPS): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: R_MIPS, b: R_MIPS): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: R_MIPS, b: R_MIPS): R_MIPS {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: R_MIPS, b: R_MIPS): R_MIPS {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: R_MIPS, b: R_MIPS): R_MIPS {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: R_MIPS, b: R_MIPS): R_MIPS {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "R_MIPS", instanceName: "elf.R_MIPS", imports: ["debug/elf"] })
private extern class _R_MIPS {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _R_MIPSConv {

    @:pure @:native("R_MIPS") static function of<T>(value: T): _R_MIPS;

}