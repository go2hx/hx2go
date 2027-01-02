package go.image.draw;

/**
    Op is a Porter-Duff compositing operator.
**/
@:forward
@:go.Type({ name: "Op", instanceName: "draw.Op", imports: ["image/draw"] })
extern abstract Op(_Op) from _Op to _Op {

    @:from static extern inline function fromBasic(value: go.GoInt): Op {
        return _OpConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Op {
        return _OpConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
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

@:go.Type({ name: "Op", instanceName: "draw.Op", imports: ["image/draw"] })
private extern class _Op {

    /**
        Draw implements the [Drawer] interface by calling the Draw function with this
        [Op].
    **/
    @:native("Draw") function draw(dst: go.image.draw.Image, r: go.image.Rectangle, src: go.image.Image, sp: go.image.Point): Void;

}

@:go.Type({ name: "draw", instanceName: "draw.draw", imports: ["image/draw"] })
private extern class _OpConv {

    @:pure @:native("Op") static function of<T>(value: T): _Op;

}