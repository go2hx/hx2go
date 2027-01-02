package go.math.big;

/**
    RoundingMode determines how a [Float] value is rounded to the
    desired precision. Rounding may change the [Float] value; the
    rounding error is described by the [Float]'s [Accuracy].
**/
@:forward
@:go.Type({ name: "RoundingMode", instanceName: "big.RoundingMode", imports: ["math/big"] })
extern abstract RoundingMode(_RoundingMode) from _RoundingMode to _RoundingMode {

    @:from static extern inline function fromBasic(value: go.Byte): RoundingMode {
        return _RoundingModeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): RoundingMode {
        return _RoundingModeConv.of(value);
    }

    @:to extern inline function toBasic(): go.Byte {
        return go.Syntax.code("byte({0})", this);
    }

    @:op(A + B) static extern inline function add(a: RoundingMode, b: RoundingMode): RoundingMode {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: RoundingMode, b: RoundingMode): RoundingMode {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: RoundingMode, b: RoundingMode): RoundingMode {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: RoundingMode, b: RoundingMode): RoundingMode {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: RoundingMode, b: RoundingMode): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: RoundingMode, b: RoundingMode): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: RoundingMode, b: RoundingMode): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: RoundingMode, b: RoundingMode): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: RoundingMode, b: RoundingMode): RoundingMode {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: RoundingMode, b: RoundingMode): RoundingMode {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: RoundingMode, b: RoundingMode): RoundingMode {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: RoundingMode, b: RoundingMode): RoundingMode {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "RoundingMode", instanceName: "big.RoundingMode", imports: ["math/big"] })
private extern class _RoundingMode {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "big", instanceName: "big.big", imports: ["math/big"] })
private extern class _RoundingModeConv {

    @:pure @:native("RoundingMode") static function of<T>(value: T): _RoundingMode;

}