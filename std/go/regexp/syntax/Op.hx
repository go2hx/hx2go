package go.regexp.syntax;

/**
    An Op is a single regular expression operator.
**/
@:forward
@:go.Type({ name: "Op", instanceName: "syntax.Op", imports: ["regexp/syntax"] })
extern abstract Op(_Op) from _Op to _Op {

    @:from static extern inline function fromBasic(value: go.UInt8): Op {
        return _OpConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Op {
        return _OpConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Op, b: Op): Op {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Op, b: Op): Op {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Op, b: Op): Op {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Op, b: Op): Op {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Op, b: Op): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Op, b: Op): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Op, b: Op): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Op, b: Op): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Op, b: Op): Op {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Op, b: Op): Op {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Op, b: Op): Op {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Op, b: Op): Op {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Op", instanceName: "syntax.Op", imports: ["regexp/syntax"] })
private extern class _Op {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "syntax", instanceName: "syntax.syntax", imports: ["regexp/syntax"] })
private extern class _OpConv {

    @:pure @:native("Op") static function of<T>(value: T): _Op;

}