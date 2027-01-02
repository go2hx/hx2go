package go.debug.elf;

/**
    Section type.
**/
@:forward
@:go.Type({ name: "SectionType", instanceName: "elf.SectionType", imports: ["debug/elf"] })
extern abstract SectionType(_SectionType) from _SectionType to _SectionType {

    @:from static extern inline function fromBasic(value: go.UInt32): SectionType {
        return _SectionTypeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): SectionType {
        return _SectionTypeConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
    }

    @:op(A + B) static extern inline function add(a: SectionType, b: SectionType): SectionType {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: SectionType, b: SectionType): SectionType {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: SectionType, b: SectionType): SectionType {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: SectionType, b: SectionType): SectionType {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: SectionType, b: SectionType): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: SectionType, b: SectionType): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: SectionType, b: SectionType): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: SectionType, b: SectionType): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: SectionType, b: SectionType): SectionType {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: SectionType, b: SectionType): SectionType {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: SectionType, b: SectionType): SectionType {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: SectionType, b: SectionType): SectionType {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "SectionType", instanceName: "elf.SectionType", imports: ["debug/elf"] })
private extern class _SectionType {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _SectionTypeConv {

    @:pure @:native("SectionType") static function of<T>(value: T): _SectionType;

}