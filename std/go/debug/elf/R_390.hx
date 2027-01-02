package go.debug.elf;

/**
    Relocation types for s390x processors.
**/
@:forward
@:go.Type({ name: "R_390", instanceName: "elf.R_390", imports: ["debug/elf"] })
extern abstract R_390(_R_390) from _R_390 to _R_390 {

    @:from static extern inline function fromBasic(value: go.GoInt): R_390 {
        return _R_390Conv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): R_390 {
        return _R_390Conv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: R_390, b: R_390): R_390 {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: R_390, b: R_390): R_390 {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: R_390, b: R_390): R_390 {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: R_390, b: R_390): R_390 {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: R_390, b: R_390): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: R_390, b: R_390): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: R_390, b: R_390): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: R_390, b: R_390): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: R_390, b: R_390): R_390 {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: R_390, b: R_390): R_390 {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: R_390, b: R_390): R_390 {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: R_390, b: R_390): R_390 {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "R_390", instanceName: "elf.R_390", imports: ["debug/elf"] })
private extern class _R_390 {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _R_390Conv {

    @:pure @:native("R_390") static function of<T>(value: T): _R_390;

}