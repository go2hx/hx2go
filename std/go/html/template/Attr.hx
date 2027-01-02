package go.html.template;

@:forward
@:go.Type({ name: "attr", instanceName: "template.attr", imports: ["html/template"] })
extern abstract Attr(_Attr) from _Attr to _Attr {

    @:from static extern inline function fromBasic(value: go.UInt8): Attr {
        return _AttrConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Attr {
        return _AttrConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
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

@:go.Type({ name: "attr", instanceName: "template.attr", imports: ["html/template"] })
private extern class _Attr {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "template", instanceName: "template.template", imports: ["html/template"] })
private extern class _AttrConv {

    @:pure @:native("attr") static function of<T>(value: T): _Attr;

}