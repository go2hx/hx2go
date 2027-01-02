package go.flag;

@:forward
@:go.Type({ name: "durationValue", instanceName: "flag.durationValue", imports: ["flag"] })
extern abstract DurationValue(_DurationValue) from _DurationValue to _DurationValue {

    @:from static extern inline function fromBasic(value: go.Int64): DurationValue {
        return _DurationValueConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): DurationValue {
        return _DurationValueConv.of(value);
    }

    @:to extern inline function toBasic(): go.Int64 {
        return go.Syntax.code("int64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: DurationValue, b: DurationValue): DurationValue {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: DurationValue, b: DurationValue): DurationValue {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: DurationValue, b: DurationValue): DurationValue {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: DurationValue, b: DurationValue): DurationValue {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: DurationValue, b: DurationValue): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: DurationValue, b: DurationValue): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: DurationValue, b: DurationValue): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: DurationValue, b: DurationValue): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: DurationValue, b: DurationValue): DurationValue {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: DurationValue, b: DurationValue): DurationValue {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: DurationValue, b: DurationValue): DurationValue {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: DurationValue, b: DurationValue): DurationValue {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "durationValue", instanceName: "flag.durationValue", imports: ["flag"] })
private extern class _DurationValue {

    @:native("Get") function get(): (Dynamic);
    @:native("Set") function set(s: String): (go.Error);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "flag", instanceName: "flag.flag", imports: ["flag"] })
private extern class _DurationValueConv {

    @:pure @:native("durationValue") static function of<T>(value: T): _DurationValue;

}