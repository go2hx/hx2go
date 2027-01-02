package go.flag;

@:forward
@:go.Type({ name: "uint64Value", instanceName: "flag.uint64Value", imports: ["flag"] })
extern abstract Uint64Value(_Uint64Value) from _Uint64Value to _Uint64Value {

    @:from static extern inline function fromBasic(value: go.UInt64): Uint64Value {
        return _Uint64ValueConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Uint64Value {
        return _Uint64ValueConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt64 {
        return go.Syntax.code("uint64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Uint64Value, b: Uint64Value): Uint64Value {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Uint64Value, b: Uint64Value): Uint64Value {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Uint64Value, b: Uint64Value): Uint64Value {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Uint64Value, b: Uint64Value): Uint64Value {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Uint64Value, b: Uint64Value): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Uint64Value, b: Uint64Value): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Uint64Value, b: Uint64Value): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Uint64Value, b: Uint64Value): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Uint64Value, b: Uint64Value): Uint64Value {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Uint64Value, b: Uint64Value): Uint64Value {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Uint64Value, b: Uint64Value): Uint64Value {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Uint64Value, b: Uint64Value): Uint64Value {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "uint64Value", instanceName: "flag.uint64Value", imports: ["flag"] })
private extern class _Uint64Value {

    @:native("Get") function get(): (Dynamic);
    @:native("Set") function set(s: String): (go.Error);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "flag", instanceName: "flag.flag", imports: ["flag"] })
private extern class _Uint64ValueConv {

    @:pure @:native("uint64Value") static function of<T>(value: T): _Uint64Value;

}