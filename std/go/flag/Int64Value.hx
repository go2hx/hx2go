package go.flag;

@:forward
@:go.Type({ name: "int64Value", instanceName: "flag.int64Value", imports: ["flag"] })
extern abstract Int64Value(_Int64Value) from _Int64Value to _Int64Value {

    @:from static extern inline function fromBasic(value: go.Int64): Int64Value {
        return _Int64ValueConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Int64Value {
        return _Int64ValueConv.of(value);
    }

    @:to extern inline function toBasic(): go.Int64 {
        return go.Syntax.code("int64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Int64Value, b: Int64Value): Int64Value {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Int64Value, b: Int64Value): Int64Value {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Int64Value, b: Int64Value): Int64Value {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Int64Value, b: Int64Value): Int64Value {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Int64Value, b: Int64Value): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Int64Value, b: Int64Value): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Int64Value, b: Int64Value): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Int64Value, b: Int64Value): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Int64Value, b: Int64Value): Int64Value {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Int64Value, b: Int64Value): Int64Value {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Int64Value, b: Int64Value): Int64Value {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Int64Value, b: Int64Value): Int64Value {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "int64Value", instanceName: "flag.int64Value", imports: ["flag"] })
private extern class _Int64Value {

    @:native("Get") function get(): (Dynamic);
    @:native("Set") function set(s: String): (go.Error);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "flag", instanceName: "flag.flag", imports: ["flag"] })
private extern class _Int64ValueConv {

    @:pure @:native("int64Value") static function of<T>(value: T): _Int64Value;

}