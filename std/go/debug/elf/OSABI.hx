package go.debug.elf;

/**
    OSABI is found in Header.Ident[EI_OSABI] and Header.OSABI.
**/
@:forward
@:go.Type({ name: "OSABI", instanceName: "elf.OSABI", imports: ["debug/elf"] })
extern abstract OSABI(_OSABI) from _OSABI to _OSABI {

    @:from static extern inline function fromBasic(value: go.Byte): OSABI {
        return _OSABIConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): OSABI {
        return _OSABIConv.of(value);
    }

    @:to extern inline function toBasic(): go.Byte {
        return go.Syntax.code("byte({0})", this);
    }

    @:op(A + B) static extern inline function add(a: OSABI, b: OSABI): OSABI {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: OSABI, b: OSABI): OSABI {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: OSABI, b: OSABI): OSABI {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: OSABI, b: OSABI): OSABI {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: OSABI, b: OSABI): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: OSABI, b: OSABI): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: OSABI, b: OSABI): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: OSABI, b: OSABI): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: OSABI, b: OSABI): OSABI {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: OSABI, b: OSABI): OSABI {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: OSABI, b: OSABI): OSABI {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: OSABI, b: OSABI): OSABI {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "OSABI", instanceName: "elf.OSABI", imports: ["debug/elf"] })
private extern class _OSABI {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _OSABIConv {

    @:pure @:native("OSABI") static function of<T>(value: T): _OSABI;

}