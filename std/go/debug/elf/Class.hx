package go.debug.elf;

/**
    Class is found in Header.Ident[EI_CLASS] and Header.Class.
**/
@:forward
@:go.Type({ name: "Class", instanceName: "elf.Class", imports: ["debug/elf"] })
extern abstract Class(_Class) from _Class to _Class {

    @:from static extern inline function fromBasic(value: go.Byte): Class {
        return _ClassConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Class {
        return _ClassConv.of(value);
    }

    @:to extern inline function toBasic(): go.Byte {
        return go.Syntax.code("byte({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Class, b: Class): Class {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Class, b: Class): Class {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Class, b: Class): Class {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Class, b: Class): Class {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Class, b: Class): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Class, b: Class): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Class, b: Class): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Class, b: Class): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Class, b: Class): Class {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Class, b: Class): Class {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Class, b: Class): Class {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Class, b: Class): Class {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Class", instanceName: "elf.Class", imports: ["debug/elf"] })
private extern class _Class {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _ClassConv {

    @:pure @:native("Class") static function of<T>(value: T): _Class;

}