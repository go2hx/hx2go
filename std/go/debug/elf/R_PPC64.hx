package go.debug.elf;

/**
    Relocation types for 64-bit PowerPC or Power Architecture processors.
    
    Values that are shared by both R_PPC and R_PPC64 are prefixed with
    R_POWERPC_ in the ELF standard. For the R_PPC64 type, the relevant
    shared relocations have been renamed with the prefix R_PPC64_.
    The original name follows the value in a comment.
**/
@:forward
@:go.Type({ name: "R_PPC64", instanceName: "elf.R_PPC64", imports: ["debug/elf"] })
extern abstract R_PPC64(_R_PPC64) from _R_PPC64 to _R_PPC64 {

    @:from static extern inline function fromBasic(value: go.GoInt): R_PPC64 {
        return _R_PPC64Conv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): R_PPC64 {
        return _R_PPC64Conv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: R_PPC64, b: R_PPC64): R_PPC64 {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: R_PPC64, b: R_PPC64): R_PPC64 {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: R_PPC64, b: R_PPC64): R_PPC64 {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: R_PPC64, b: R_PPC64): R_PPC64 {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: R_PPC64, b: R_PPC64): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: R_PPC64, b: R_PPC64): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: R_PPC64, b: R_PPC64): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: R_PPC64, b: R_PPC64): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: R_PPC64, b: R_PPC64): R_PPC64 {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: R_PPC64, b: R_PPC64): R_PPC64 {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: R_PPC64, b: R_PPC64): R_PPC64 {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: R_PPC64, b: R_PPC64): R_PPC64 {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "R_PPC64", instanceName: "elf.R_PPC64", imports: ["debug/elf"] })
private extern class _R_PPC64 {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _R_PPC64Conv {

    @:pure @:native("R_PPC64") static function of<T>(value: T): _R_PPC64;

}