package go.debug.dwarf;

/**
    A Tag is the classification (the type) of an [Entry].
**/
@:forward
@:go.Type({ name: "Tag", instanceName: "dwarf.Tag", imports: ["debug/dwarf"] })
extern abstract Tag(_Tag) from _Tag to _Tag {

    @:from static extern inline function fromBasic(value: go.UInt32): Tag {
        return _TagConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Tag {
        return _TagConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Tag, b: Tag): Tag {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Tag, b: Tag): Tag {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Tag, b: Tag): Tag {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Tag, b: Tag): Tag {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Tag, b: Tag): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Tag, b: Tag): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Tag, b: Tag): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Tag, b: Tag): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Tag, b: Tag): Tag {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Tag, b: Tag): Tag {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Tag, b: Tag): Tag {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Tag, b: Tag): Tag {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Tag", instanceName: "dwarf.Tag", imports: ["debug/dwarf"] })
private extern class _Tag {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "dwarf", instanceName: "dwarf.dwarf", imports: ["debug/dwarf"] })
private extern class _TagConv {

    @:pure @:native("Tag") static function of<T>(value: T): _Tag;

}