package go.html.template;

@:forward
@:go.Type({ name: "urlPart", instanceName: "template.urlPart", imports: ["html/template"] })
extern abstract UrlPart(_UrlPart) from _UrlPart to _UrlPart {

    @:from static extern inline function fromBasic(value: go.UInt8): UrlPart {
        return _UrlPartConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): UrlPart {
        return _UrlPartConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: UrlPart, b: UrlPart): UrlPart {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: UrlPart, b: UrlPart): UrlPart {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: UrlPart, b: UrlPart): UrlPart {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: UrlPart, b: UrlPart): UrlPart {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: UrlPart, b: UrlPart): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: UrlPart, b: UrlPart): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: UrlPart, b: UrlPart): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: UrlPart, b: UrlPart): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: UrlPart, b: UrlPart): UrlPart {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: UrlPart, b: UrlPart): UrlPart {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: UrlPart, b: UrlPart): UrlPart {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: UrlPart, b: UrlPart): UrlPart {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "urlPart", instanceName: "template.urlPart", imports: ["html/template"] })
private extern class _UrlPart {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "template", instanceName: "template.template", imports: ["html/template"] })
private extern class _UrlPartConv {

    @:pure @:native("urlPart") static function of<T>(value: T): _UrlPart;

}