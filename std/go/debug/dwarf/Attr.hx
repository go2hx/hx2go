package go.debug.dwarf;

/**
    An Attr identifies the attribute type in a DWARF [Entry.Field].
**/
@:forward
@:go.Type({ name: "Attr", instanceName: "dwarf.Attr", imports: ["debug/dwarf"] })
extern abstract Attr(_Attr) from _Attr to _Attr {

    @:from static extern inline function fromBasic(value: go.UInt32): Attr {
        return _AttrConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Attr {
        return _AttrConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Attr, b: Attr): Attr {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Attr, b: Attr): Attr {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Attr, b: Attr): Attr {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Attr, b: Attr): Attr {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Attr, b: Attr): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Attr, b: Attr): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Attr, b: Attr): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Attr, b: Attr): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Attr, b: Attr): Attr {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Attr, b: Attr): Attr {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Attr, b: Attr): Attr {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Attr, b: Attr): Attr {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Attr", instanceName: "dwarf.Attr", imports: ["debug/dwarf"] })
private extern class _Attr {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "dwarf", instanceName: "dwarf.dwarf", imports: ["debug/dwarf"] })
private extern class _AttrConv {

    @:pure @:native("Attr") static function of<T>(value: T): _Attr;

}