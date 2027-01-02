package go.debug.elf;

/**
    Data is found in Header.Ident[EI_DATA] and Header.Data.
**/
@:forward
@:go.Type({ name: "Data", instanceName: "elf.Data", imports: ["debug/elf"] })
extern abstract Data(_Data) from _Data to _Data {

    @:from static extern inline function fromBasic(value: go.Byte): Data {
        return _DataConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Data {
        return _DataConv.of(value);
    }

    @:to extern inline function toBasic(): go.Byte {
        return go.Syntax.code("byte({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Data, b: Data): Data {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Data, b: Data): Data {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Data, b: Data): Data {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Data, b: Data): Data {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Data, b: Data): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Data, b: Data): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Data, b: Data): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Data, b: Data): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Data, b: Data): Data {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Data, b: Data): Data {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Data, b: Data): Data {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Data, b: Data): Data {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Data", instanceName: "elf.Data", imports: ["debug/elf"] })
private extern class _Data {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _DataConv {

    @:pure @:native("Data") static function of<T>(value: T): _Data;

}