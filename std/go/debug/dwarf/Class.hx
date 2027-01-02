package go.debug.dwarf;

/**
    A Class is the DWARF 4 class of an attribute value.
    
    In general, a given attribute's value may take on one of several
    possible classes defined by DWARF, each of which leads to a
    slightly different interpretation of the attribute.
    
    DWARF version 4 distinguishes attribute value classes more finely
    than previous versions of DWARF. The reader will disambiguate
    coarser classes from earlier versions of DWARF into the appropriate
    DWARF 4 class. For example, DWARF 2 uses "constant" for constants
    as well as all types of section offsets, but the reader will
    canonicalize attributes in DWARF 2 files that refer to section
    offsets to one of the Class*Ptr classes, even though these classes
    were only defined in DWARF 3.
**/
@:forward
@:go.Type({ name: "Class", instanceName: "dwarf.Class", imports: ["debug/dwarf"] })
extern abstract Class(_Class) from _Class to _Class {

    @:from static extern inline function fromBasic(value: go.GoInt): Class {
        return _ClassConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Class {
        return _ClassConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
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

@:go.Type({ name: "Class", instanceName: "dwarf.Class", imports: ["debug/dwarf"] })
private extern class _Class {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "dwarf", instanceName: "dwarf.dwarf", imports: ["debug/dwarf"] })
private extern class _ClassConv {

    @:pure @:native("Class") static function of<T>(value: T): _Class;

}