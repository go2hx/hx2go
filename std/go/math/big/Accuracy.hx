package go.math.big;

/**
    Accuracy describes the rounding error produced by the most recent
    operation that generated a [Float] value, relative to the exact value.
**/
@:forward
@:go.Type({ name: "Accuracy", instanceName: "big.Accuracy", imports: ["math/big"] })
extern abstract Accuracy(_Accuracy) from _Accuracy to _Accuracy {

    @:from static extern inline function fromBasic(value: go.Int8): Accuracy {
        return _AccuracyConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Accuracy {
        return _AccuracyConv.of(value);
    }

    @:to extern inline function toBasic(): go.Int8 {
        return go.Syntax.code("int8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Accuracy, b: Accuracy): Accuracy {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Accuracy, b: Accuracy): Accuracy {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Accuracy, b: Accuracy): Accuracy {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Accuracy, b: Accuracy): Accuracy {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Accuracy, b: Accuracy): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Accuracy, b: Accuracy): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Accuracy, b: Accuracy): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Accuracy, b: Accuracy): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Accuracy, b: Accuracy): Accuracy {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Accuracy, b: Accuracy): Accuracy {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Accuracy, b: Accuracy): Accuracy {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Accuracy, b: Accuracy): Accuracy {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Accuracy", instanceName: "big.Accuracy", imports: ["math/big"] })
private extern class _Accuracy {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "big", instanceName: "big.big", imports: ["math/big"] })
private extern class _AccuracyConv {

    @:pure @:native("Accuracy") static function of<T>(value: T): _Accuracy;

}