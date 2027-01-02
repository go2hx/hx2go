package go.go.constant;

/**
    Kind specifies the kind of value represented by a [Value].
**/
@:forward
@:go.Type({ name: "Kind", instanceName: "constant.Kind", imports: ["go/constant"] })
extern abstract Kind(_Kind) from _Kind to _Kind {

    @:from static extern inline function fromBasic(value: go.GoInt): Kind {
        return _KindConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Kind {
        return _KindConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Kind, b: Kind): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Kind, b: Kind): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Kind, b: Kind): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Kind, b: Kind): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Kind", instanceName: "constant.Kind", imports: ["go/constant"] })
private extern class _Kind {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "constant", instanceName: "constant.constant", imports: ["go/constant"] })
private extern class _KindConv {

    @:pure @:native("Kind") static function of<T>(value: T): _Kind;

}