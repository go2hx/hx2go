package go.regexp.syntax;

/**
    An InstOp is an instruction opcode.
**/
@:forward
@:go.Type({ name: "InstOp", instanceName: "syntax.InstOp", imports: ["regexp/syntax"] })
extern abstract InstOp(_InstOp) from _InstOp to _InstOp {

    @:from static extern inline function fromBasic(value: go.UInt8): InstOp {
        return _InstOpConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): InstOp {
        return _InstOpConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: InstOp, b: InstOp): InstOp {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: InstOp, b: InstOp): InstOp {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: InstOp, b: InstOp): InstOp {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: InstOp, b: InstOp): InstOp {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: InstOp, b: InstOp): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: InstOp, b: InstOp): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: InstOp, b: InstOp): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: InstOp, b: InstOp): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: InstOp, b: InstOp): InstOp {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: InstOp, b: InstOp): InstOp {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: InstOp, b: InstOp): InstOp {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: InstOp, b: InstOp): InstOp {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "InstOp", instanceName: "syntax.InstOp", imports: ["regexp/syntax"] })
private extern class _InstOp {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "syntax", instanceName: "syntax.syntax", imports: ["regexp/syntax"] })
private extern class _InstOpConv {

    @:pure @:native("InstOp") static function of<T>(value: T): _InstOp;

}