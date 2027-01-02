package go.debug.elf;

/**
    Prog.Type
**/
@:forward
@:go.Type({ name: "ProgType", instanceName: "elf.ProgType", imports: ["debug/elf"] })
extern abstract ProgType(_ProgType) from _ProgType to _ProgType {

    @:from static extern inline function fromBasic(value: go.GoInt): ProgType {
        return _ProgTypeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): ProgType {
        return _ProgTypeConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: ProgType, b: ProgType): ProgType {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: ProgType, b: ProgType): ProgType {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: ProgType, b: ProgType): ProgType {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: ProgType, b: ProgType): ProgType {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: ProgType, b: ProgType): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: ProgType, b: ProgType): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: ProgType, b: ProgType): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: ProgType, b: ProgType): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: ProgType, b: ProgType): ProgType {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: ProgType, b: ProgType): ProgType {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: ProgType, b: ProgType): ProgType {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: ProgType, b: ProgType): ProgType {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "ProgType", instanceName: "elf.ProgType", imports: ["debug/elf"] })
private extern class _ProgType {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _ProgTypeConv {

    @:pure @:native("ProgType") static function of<T>(value: T): _ProgType;

}