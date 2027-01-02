package go.flag;

@:forward
@:go.Type({ name: "intValue", instanceName: "flag.intValue", imports: ["flag"] })
extern abstract IntValue(_IntValue) from _IntValue to _IntValue {

    @:from static extern inline function fromBasic(value: go.GoInt): IntValue {
        return _IntValueConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): IntValue {
        return _IntValueConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: IntValue, b: IntValue): IntValue {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: IntValue, b: IntValue): IntValue {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: IntValue, b: IntValue): IntValue {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: IntValue, b: IntValue): IntValue {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: IntValue, b: IntValue): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: IntValue, b: IntValue): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: IntValue, b: IntValue): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: IntValue, b: IntValue): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: IntValue, b: IntValue): IntValue {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: IntValue, b: IntValue): IntValue {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: IntValue, b: IntValue): IntValue {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: IntValue, b: IntValue): IntValue {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "intValue", instanceName: "flag.intValue", imports: ["flag"] })
private extern class _IntValue {

    @:native("Get") function get(): (Dynamic);
    @:native("Set") function set(s: String): (go.Error);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "flag", instanceName: "flag.flag", imports: ["flag"] })
private extern class _IntValueConv {

    @:pure @:native("intValue") static function of<T>(value: T): _IntValue;

}