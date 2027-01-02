package go.debug.elf;

/**
    Relocation types for LoongArch.
**/
@:forward
@:go.Type({ name: "R_LARCH", instanceName: "elf.R_LARCH", imports: ["debug/elf"] })
extern abstract R_LARCH(_R_LARCH) from _R_LARCH to _R_LARCH {

    @:from static extern inline function fromBasic(value: go.GoInt): R_LARCH {
        return _R_LARCHConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): R_LARCH {
        return _R_LARCHConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: R_LARCH, b: R_LARCH): R_LARCH {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: R_LARCH, b: R_LARCH): R_LARCH {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: R_LARCH, b: R_LARCH): R_LARCH {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: R_LARCH, b: R_LARCH): R_LARCH {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: R_LARCH, b: R_LARCH): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: R_LARCH, b: R_LARCH): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: R_LARCH, b: R_LARCH): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: R_LARCH, b: R_LARCH): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: R_LARCH, b: R_LARCH): R_LARCH {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: R_LARCH, b: R_LARCH): R_LARCH {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: R_LARCH, b: R_LARCH): R_LARCH {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: R_LARCH, b: R_LARCH): R_LARCH {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "R_LARCH", instanceName: "elf.R_LARCH", imports: ["debug/elf"] })
private extern class _R_LARCH {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _R_LARCHConv {

    @:pure @:native("R_LARCH") static function of<T>(value: T): _R_LARCH;

}