package go.debug.elf;

/**
    Relocation types for PowerPC.
    
    Values that are shared by both R_PPC and R_PPC64 are prefixed with
    R_POWERPC_ in the ELF standard. For the R_PPC type, the relevant
    shared relocations have been renamed with the prefix R_PPC_.
    The original name follows the value in a comment.
**/
@:forward
@:go.Type({ name: "R_PPC", instanceName: "elf.R_PPC", imports: ["debug/elf"] })
extern abstract R_PPC(_R_PPC) from _R_PPC to _R_PPC {

    @:from static extern inline function fromBasic(value: go.GoInt): R_PPC {
        return _R_PPCConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): R_PPC {
        return _R_PPCConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: R_PPC, b: R_PPC): R_PPC {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: R_PPC, b: R_PPC): R_PPC {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: R_PPC, b: R_PPC): R_PPC {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: R_PPC, b: R_PPC): R_PPC {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: R_PPC, b: R_PPC): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: R_PPC, b: R_PPC): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: R_PPC, b: R_PPC): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: R_PPC, b: R_PPC): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: R_PPC, b: R_PPC): R_PPC {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: R_PPC, b: R_PPC): R_PPC {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: R_PPC, b: R_PPC): R_PPC {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: R_PPC, b: R_PPC): R_PPC {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "R_PPC", instanceName: "elf.R_PPC", imports: ["debug/elf"] })
private extern class _R_PPC {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _R_PPCConv {

    @:pure @:native("R_PPC") static function of<T>(value: T): _R_PPC;

}