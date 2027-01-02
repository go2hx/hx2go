package go.debug.elf;

/**
    Dyn.Tag
**/
@:forward
@:go.Type({ name: "DynTag", instanceName: "elf.DynTag", imports: ["debug/elf"] })
extern abstract DynTag(_DynTag) from _DynTag to _DynTag {

    @:from static extern inline function fromBasic(value: go.GoInt): DynTag {
        return _DynTagConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): DynTag {
        return _DynTagConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: DynTag, b: DynTag): DynTag {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: DynTag, b: DynTag): DynTag {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: DynTag, b: DynTag): DynTag {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: DynTag, b: DynTag): DynTag {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: DynTag, b: DynTag): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: DynTag, b: DynTag): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: DynTag, b: DynTag): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: DynTag, b: DynTag): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: DynTag, b: DynTag): DynTag {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: DynTag, b: DynTag): DynTag {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: DynTag, b: DynTag): DynTag {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: DynTag, b: DynTag): DynTag {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "DynTag", instanceName: "elf.DynTag", imports: ["debug/elf"] })
private extern class _DynTag {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _DynTagConv {

    @:pure @:native("DynTag") static function of<T>(value: T): _DynTag;

}