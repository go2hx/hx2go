package go.html.template;

@:forward
@:go.Type({ name: "jsCtx", instanceName: "template.jsCtx", imports: ["html/template"] })
extern abstract JsCtx(_JsCtx) from _JsCtx to _JsCtx {

    @:from static extern inline function fromBasic(value: go.UInt8): JsCtx {
        return _JsCtxConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): JsCtx {
        return _JsCtxConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: JsCtx, b: JsCtx): JsCtx {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: JsCtx, b: JsCtx): JsCtx {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: JsCtx, b: JsCtx): JsCtx {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: JsCtx, b: JsCtx): JsCtx {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: JsCtx, b: JsCtx): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: JsCtx, b: JsCtx): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: JsCtx, b: JsCtx): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: JsCtx, b: JsCtx): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: JsCtx, b: JsCtx): JsCtx {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: JsCtx, b: JsCtx): JsCtx {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: JsCtx, b: JsCtx): JsCtx {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: JsCtx, b: JsCtx): JsCtx {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "jsCtx", instanceName: "template.jsCtx", imports: ["html/template"] })
private extern class _JsCtx {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "template", instanceName: "template.template", imports: ["html/template"] })
private extern class _JsCtxConv {

    @:pure @:native("jsCtx") static function of<T>(value: T): _JsCtx;

}