package go.debug.elf;

/**
    Relocation types for 386.
**/
@:forward
@:go.Type({ name: "R_386", instanceName: "elf.R_386", imports: ["debug/elf"] })
extern abstract R_386(_R_386) from _R_386 to _R_386 {

    @:from static extern inline function fromBasic(value: go.GoInt): R_386 {
        return _R_386Conv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): R_386 {
        return _R_386Conv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: R_386, b: R_386): R_386 {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: R_386, b: R_386): R_386 {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: R_386, b: R_386): R_386 {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: R_386, b: R_386): R_386 {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: R_386, b: R_386): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: R_386, b: R_386): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: R_386, b: R_386): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: R_386, b: R_386): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: R_386, b: R_386): R_386 {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: R_386, b: R_386): R_386 {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: R_386, b: R_386): R_386 {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: R_386, b: R_386): R_386 {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "R_386", instanceName: "elf.R_386", imports: ["debug/elf"] })
private extern class _R_386 {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _R_386Conv {

    @:pure @:native("R_386") static function of<T>(value: T): _R_386;

}