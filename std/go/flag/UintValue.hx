package go.flag;

@:forward
@:go.Type({ name: "uintValue", instanceName: "flag.uintValue", imports: ["flag"] })
extern abstract UintValue(_UintValue) from _UintValue to _UintValue {

    @:from static extern inline function fromBasic(value: go.GoUInt): UintValue {
        return _UintValueConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): UintValue {
        return _UintValueConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoUInt {
        return go.Syntax.code("uint({0})", this);
    }

    @:op(A + B) static extern inline function add(a: UintValue, b: UintValue): UintValue {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: UintValue, b: UintValue): UintValue {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: UintValue, b: UintValue): UintValue {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: UintValue, b: UintValue): UintValue {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: UintValue, b: UintValue): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: UintValue, b: UintValue): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: UintValue, b: UintValue): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: UintValue, b: UintValue): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: UintValue, b: UintValue): UintValue {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: UintValue, b: UintValue): UintValue {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: UintValue, b: UintValue): UintValue {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: UintValue, b: UintValue): UintValue {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "uintValue", instanceName: "flag.uintValue", imports: ["flag"] })
private extern class _UintValue {

    @:native("Get") function get(): (Dynamic);
    @:native("Set") function set(s: String): (go.Error);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "flag", instanceName: "flag.flag", imports: ["flag"] })
private extern class _UintValueConv {

    @:pure @:native("uintValue") static function of<T>(value: T): _UintValue;

}