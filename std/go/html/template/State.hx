package go.html.template;

@:forward
@:go.Type({ name: "state", instanceName: "template.state", imports: ["html/template"] })
extern abstract State(_State) from _State to _State {

    @:from static extern inline function fromBasic(value: go.UInt8): State {
        return _StateConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): State {
        return _StateConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: State, b: State): State {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: State, b: State): State {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: State, b: State): State {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: State, b: State): State {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: State, b: State): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: State, b: State): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: State, b: State): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: State, b: State): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: State, b: State): State {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: State, b: State): State {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: State, b: State): State {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: State, b: State): State {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "state", instanceName: "template.state", imports: ["html/template"] })
private extern class _State {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "template", instanceName: "template.template", imports: ["html/template"] })
private extern class _StateConv {

    @:pure @:native("state") static function of<T>(value: T): _State;

}