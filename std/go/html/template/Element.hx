package go.html.template;

@:forward
@:go.Type({ name: "element", instanceName: "template.element", imports: ["html/template"] })
extern abstract Element(_Element) from _Element to _Element {

    @:from static extern inline function fromBasic(value: go.UInt8): Element {
        return _ElementConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Element {
        return _ElementConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Element, b: Element): Element {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Element, b: Element): Element {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Element, b: Element): Element {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Element, b: Element): Element {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Element, b: Element): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Element, b: Element): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Element, b: Element): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Element, b: Element): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Element, b: Element): Element {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Element, b: Element): Element {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Element, b: Element): Element {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Element, b: Element): Element {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "element", instanceName: "template.element", imports: ["html/template"] })
private extern class _Element {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "template", instanceName: "template.template", imports: ["html/template"] })
private extern class _ElementConv {

    @:pure @:native("element") static function of<T>(value: T): _Element;

}