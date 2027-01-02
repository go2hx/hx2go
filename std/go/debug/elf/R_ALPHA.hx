package go.debug.elf;

/**
    Relocation types for Alpha.
**/
@:forward
@:go.Type({ name: "R_ALPHA", instanceName: "elf.R_ALPHA", imports: ["debug/elf"] })
extern abstract R_ALPHA(_R_ALPHA) from _R_ALPHA to _R_ALPHA {

    @:from static extern inline function fromBasic(value: go.GoInt): R_ALPHA {
        return _R_ALPHAConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): R_ALPHA {
        return _R_ALPHAConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: R_ALPHA, b: R_ALPHA): R_ALPHA {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: R_ALPHA, b: R_ALPHA): R_ALPHA {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: R_ALPHA, b: R_ALPHA): R_ALPHA {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: R_ALPHA, b: R_ALPHA): R_ALPHA {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: R_ALPHA, b: R_ALPHA): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: R_ALPHA, b: R_ALPHA): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: R_ALPHA, b: R_ALPHA): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: R_ALPHA, b: R_ALPHA): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: R_ALPHA, b: R_ALPHA): R_ALPHA {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: R_ALPHA, b: R_ALPHA): R_ALPHA {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: R_ALPHA, b: R_ALPHA): R_ALPHA {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: R_ALPHA, b: R_ALPHA): R_ALPHA {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "R_ALPHA", instanceName: "elf.R_ALPHA", imports: ["debug/elf"] })
private extern class _R_ALPHA {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _R_ALPHAConv {

    @:pure @:native("R_ALPHA") static function of<T>(value: T): _R_ALPHA;

}