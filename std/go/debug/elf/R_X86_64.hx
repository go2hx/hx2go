package go.debug.elf;

/**
    Relocation types for x86-64.
**/
@:forward
@:go.Type({ name: "R_X86_64", instanceName: "elf.R_X86_64", imports: ["debug/elf"] })
extern abstract R_X86_64(_R_X86_64) from _R_X86_64 to _R_X86_64 {

    @:from static extern inline function fromBasic(value: go.GoInt): R_X86_64 {
        return _R_X86_64Conv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): R_X86_64 {
        return _R_X86_64Conv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: R_X86_64, b: R_X86_64): R_X86_64 {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: R_X86_64, b: R_X86_64): R_X86_64 {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: R_X86_64, b: R_X86_64): R_X86_64 {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: R_X86_64, b: R_X86_64): R_X86_64 {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: R_X86_64, b: R_X86_64): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: R_X86_64, b: R_X86_64): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: R_X86_64, b: R_X86_64): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: R_X86_64, b: R_X86_64): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: R_X86_64, b: R_X86_64): R_X86_64 {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: R_X86_64, b: R_X86_64): R_X86_64 {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: R_X86_64, b: R_X86_64): R_X86_64 {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: R_X86_64, b: R_X86_64): R_X86_64 {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "R_X86_64", instanceName: "elf.R_X86_64", imports: ["debug/elf"] })
private extern class _R_X86_64 {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _R_X86_64Conv {

    @:pure @:native("R_X86_64") static function of<T>(value: T): _R_X86_64;

}