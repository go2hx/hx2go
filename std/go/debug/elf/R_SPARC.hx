package go.debug.elf;

/**
    Relocation types for SPARC.
**/
@:forward
@:go.Type({ name: "R_SPARC", instanceName: "elf.R_SPARC", imports: ["debug/elf"] })
extern abstract R_SPARC(_R_SPARC) from _R_SPARC to _R_SPARC {

    @:from static extern inline function fromBasic(value: go.GoInt): R_SPARC {
        return _R_SPARCConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): R_SPARC {
        return _R_SPARCConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: R_SPARC, b: R_SPARC): R_SPARC {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: R_SPARC, b: R_SPARC): R_SPARC {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: R_SPARC, b: R_SPARC): R_SPARC {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: R_SPARC, b: R_SPARC): R_SPARC {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: R_SPARC, b: R_SPARC): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: R_SPARC, b: R_SPARC): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: R_SPARC, b: R_SPARC): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: R_SPARC, b: R_SPARC): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: R_SPARC, b: R_SPARC): R_SPARC {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: R_SPARC, b: R_SPARC): R_SPARC {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: R_SPARC, b: R_SPARC): R_SPARC {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: R_SPARC, b: R_SPARC): R_SPARC {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "R_SPARC", instanceName: "elf.R_SPARC", imports: ["debug/elf"] })
private extern class _R_SPARC {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _R_SPARCConv {

    @:pure @:native("R_SPARC") static function of<T>(value: T): _R_SPARC;

}