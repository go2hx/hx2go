package go.debug.elf;

/**
    NType values; used in core files.
**/
@:forward
@:go.Type({ name: "NType", instanceName: "elf.NType", imports: ["debug/elf"] })
extern abstract NType(_NType) from _NType to _NType {

    @:from static extern inline function fromBasic(value: go.GoInt): NType {
        return _NTypeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): NType {
        return _NTypeConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: NType, b: NType): NType {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: NType, b: NType): NType {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: NType, b: NType): NType {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: NType, b: NType): NType {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: NType, b: NType): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: NType, b: NType): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: NType, b: NType): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: NType, b: NType): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: NType, b: NType): NType {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: NType, b: NType): NType {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: NType, b: NType): NType {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: NType, b: NType): NType {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "NType", instanceName: "elf.NType", imports: ["debug/elf"] })
private extern class _NType {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _NTypeConv {

    @:pure @:native("NType") static function of<T>(value: T): _NType;

}