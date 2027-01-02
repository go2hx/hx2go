package go.debug.elf;

/**
    Relocation types for AArch64 (aka arm64)
**/
@:forward
@:go.Type({ name: "R_AARCH64", instanceName: "elf.R_AARCH64", imports: ["debug/elf"] })
extern abstract R_AARCH64(_R_AARCH64) from _R_AARCH64 to _R_AARCH64 {

    @:from static extern inline function fromBasic(value: go.GoInt): R_AARCH64 {
        return _R_AARCH64Conv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): R_AARCH64 {
        return _R_AARCH64Conv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: R_AARCH64, b: R_AARCH64): R_AARCH64 {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: R_AARCH64, b: R_AARCH64): R_AARCH64 {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: R_AARCH64, b: R_AARCH64): R_AARCH64 {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: R_AARCH64, b: R_AARCH64): R_AARCH64 {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: R_AARCH64, b: R_AARCH64): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: R_AARCH64, b: R_AARCH64): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: R_AARCH64, b: R_AARCH64): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: R_AARCH64, b: R_AARCH64): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: R_AARCH64, b: R_AARCH64): R_AARCH64 {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: R_AARCH64, b: R_AARCH64): R_AARCH64 {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: R_AARCH64, b: R_AARCH64): R_AARCH64 {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: R_AARCH64, b: R_AARCH64): R_AARCH64 {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "R_AARCH64", instanceName: "elf.R_AARCH64", imports: ["debug/elf"] })
private extern class _R_AARCH64 {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _R_AARCH64Conv {

    @:pure @:native("R_AARCH64") static function of<T>(value: T): _R_AARCH64;

}