package go.debug.macho;

/**
    A Type is the Mach-O file type, e.g. an object file, executable, or dynamic library.
**/
@:forward
@:go.Type({ name: "Type", instanceName: "macho.Type", imports: ["debug/macho"] })
extern abstract Type(_Type) from _Type to _Type {

    @:from static extern inline function fromBasic(value: go.UInt32): Type {
        return _TypeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Type {
        return _TypeConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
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

@:go.Type({ name: "Type", instanceName: "macho.Type", imports: ["debug/macho"] })
private extern class _Type {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "macho", instanceName: "macho.macho", imports: ["debug/macho"] })
private extern class _TypeConv {

    @:pure @:native("Type") static function of<T>(value: T): _Type;

}