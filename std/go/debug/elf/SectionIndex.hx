package go.debug.elf;

/**
    Special section indices.
**/
@:forward
@:go.Type({ name: "SectionIndex", instanceName: "elf.SectionIndex", imports: ["debug/elf"] })
extern abstract SectionIndex(_SectionIndex) from _SectionIndex to _SectionIndex {

    @:from static extern inline function fromBasic(value: go.GoInt): SectionIndex {
        return _SectionIndexConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): SectionIndex {
        return _SectionIndexConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: SectionIndex, b: SectionIndex): SectionIndex {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: SectionIndex, b: SectionIndex): SectionIndex {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: SectionIndex, b: SectionIndex): SectionIndex {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: SectionIndex, b: SectionIndex): SectionIndex {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: SectionIndex, b: SectionIndex): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: SectionIndex, b: SectionIndex): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: SectionIndex, b: SectionIndex): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: SectionIndex, b: SectionIndex): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: SectionIndex, b: SectionIndex): SectionIndex {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: SectionIndex, b: SectionIndex): SectionIndex {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: SectionIndex, b: SectionIndex): SectionIndex {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: SectionIndex, b: SectionIndex): SectionIndex {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "SectionIndex", instanceName: "elf.SectionIndex", imports: ["debug/elf"] })
private extern class _SectionIndex {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _SectionIndexConv {

    @:pure @:native("SectionIndex") static function of<T>(value: T): _SectionIndex;

}