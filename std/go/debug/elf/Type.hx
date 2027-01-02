package go.debug.elf;

/**
    Type is found in Header.Type.
**/
@:forward
@:go.Type({ name: "Type", instanceName: "elf.Type", imports: ["debug/elf"] })
extern abstract Type(_Type) from _Type to _Type {

    @:from static extern inline function fromBasic(value: go.UInt16): Type {
        return _TypeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Type {
        return _TypeConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt16 {
        return go.Syntax.code("uint16({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Type, b: Type): Type {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Type, b: Type): Type {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Type, b: Type): Type {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Type, b: Type): Type {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Type, b: Type): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Type, b: Type): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Type, b: Type): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Type, b: Type): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Type, b: Type): Type {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Type, b: Type): Type {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Type, b: Type): Type {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Type, b: Type): Type {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Type", instanceName: "elf.Type", imports: ["debug/elf"] })
private extern class _Type {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _TypeConv {

    @:pure @:native("Type") static function of<T>(value: T): _Type;

}