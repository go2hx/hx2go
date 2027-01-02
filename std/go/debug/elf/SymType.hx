package go.debug.elf;

/**
    Symbol type - ELFNN_ST_TYPE - st_info
**/
@:forward
@:go.Type({ name: "SymType", instanceName: "elf.SymType", imports: ["debug/elf"] })
extern abstract SymType(_SymType) from _SymType to _SymType {

    @:from static extern inline function fromBasic(value: go.GoInt): SymType {
        return _SymTypeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): SymType {
        return _SymTypeConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: SymType, b: SymType): SymType {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: SymType, b: SymType): SymType {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: SymType, b: SymType): SymType {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: SymType, b: SymType): SymType {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: SymType, b: SymType): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: SymType, b: SymType): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: SymType, b: SymType): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: SymType, b: SymType): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: SymType, b: SymType): SymType {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: SymType, b: SymType): SymType {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: SymType, b: SymType): SymType {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: SymType, b: SymType): SymType {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "SymType", instanceName: "elf.SymType", imports: ["debug/elf"] })
private extern class _SymType {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _SymTypeConv {

    @:pure @:native("SymType") static function of<T>(value: T): _SymType;

}