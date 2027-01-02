package go.debug.elf;

/**
    Section flags.
**/
@:forward
@:go.Type({ name: "SectionFlag", instanceName: "elf.SectionFlag", imports: ["debug/elf"] })
extern abstract SectionFlag(_SectionFlag) from _SectionFlag to _SectionFlag {

    @:from static extern inline function fromBasic(value: go.UInt32): SectionFlag {
        return _SectionFlagConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): SectionFlag {
        return _SectionFlagConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
    }

    @:op(A + B) static extern inline function add(a: SectionFlag, b: SectionFlag): SectionFlag {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: SectionFlag, b: SectionFlag): SectionFlag {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: SectionFlag, b: SectionFlag): SectionFlag {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: SectionFlag, b: SectionFlag): SectionFlag {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: SectionFlag, b: SectionFlag): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: SectionFlag, b: SectionFlag): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: SectionFlag, b: SectionFlag): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: SectionFlag, b: SectionFlag): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: SectionFlag, b: SectionFlag): SectionFlag {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: SectionFlag, b: SectionFlag): SectionFlag {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: SectionFlag, b: SectionFlag): SectionFlag {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: SectionFlag, b: SectionFlag): SectionFlag {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "SectionFlag", instanceName: "elf.SectionFlag", imports: ["debug/elf"] })
private extern class _SectionFlag {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _SectionFlagConv {

    @:pure @:native("SectionFlag") static function of<T>(value: T): _SectionFlag;

}