package go.debug.elf;

/**
    Relocation types for RISC-V processors.
**/
@:forward
@:go.Type({ name: "R_RISCV", instanceName: "elf.R_RISCV", imports: ["debug/elf"] })
extern abstract R_RISCV(_R_RISCV) from _R_RISCV to _R_RISCV {

    @:from static extern inline function fromBasic(value: go.GoInt): R_RISCV {
        return _R_RISCVConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): R_RISCV {
        return _R_RISCVConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: R_RISCV, b: R_RISCV): R_RISCV {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: R_RISCV, b: R_RISCV): R_RISCV {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: R_RISCV, b: R_RISCV): R_RISCV {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: R_RISCV, b: R_RISCV): R_RISCV {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: R_RISCV, b: R_RISCV): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: R_RISCV, b: R_RISCV): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: R_RISCV, b: R_RISCV): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: R_RISCV, b: R_RISCV): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: R_RISCV, b: R_RISCV): R_RISCV {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: R_RISCV, b: R_RISCV): R_RISCV {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: R_RISCV, b: R_RISCV): R_RISCV {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: R_RISCV, b: R_RISCV): R_RISCV {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "R_RISCV", instanceName: "elf.R_RISCV", imports: ["debug/elf"] })
private extern class _R_RISCV {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _R_RISCVConv {

    @:pure @:native("R_RISCV") static function of<T>(value: T): _R_RISCV;

}