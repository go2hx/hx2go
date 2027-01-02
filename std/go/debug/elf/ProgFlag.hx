package go.debug.elf;

/**
    Prog.Flag
**/
@:forward
@:go.Type({ name: "ProgFlag", instanceName: "elf.ProgFlag", imports: ["debug/elf"] })
extern abstract ProgFlag(_ProgFlag) from _ProgFlag to _ProgFlag {

    @:from static extern inline function fromBasic(value: go.UInt32): ProgFlag {
        return _ProgFlagConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): ProgFlag {
        return _ProgFlagConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
    }

    @:op(A + B) static extern inline function add(a: ProgFlag, b: ProgFlag): ProgFlag {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: ProgFlag, b: ProgFlag): ProgFlag {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: ProgFlag, b: ProgFlag): ProgFlag {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: ProgFlag, b: ProgFlag): ProgFlag {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: ProgFlag, b: ProgFlag): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: ProgFlag, b: ProgFlag): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: ProgFlag, b: ProgFlag): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: ProgFlag, b: ProgFlag): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: ProgFlag, b: ProgFlag): ProgFlag {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: ProgFlag, b: ProgFlag): ProgFlag {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: ProgFlag, b: ProgFlag): ProgFlag {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: ProgFlag, b: ProgFlag): ProgFlag {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "ProgFlag", instanceName: "elf.ProgFlag", imports: ["debug/elf"] })
private extern class _ProgFlag {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _ProgFlagConv {

    @:pure @:native("ProgFlag") static function of<T>(value: T): _ProgFlag;

}