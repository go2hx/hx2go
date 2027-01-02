package go.flag;

@:forward
@:go.Type({ name: "float64Value", instanceName: "flag.float64Value", imports: ["flag"] })
extern abstract Float64Value(_Float64Value) from _Float64Value to _Float64Value {

    @:from static extern inline function fromBasic(value: Float): Float64Value {
        return _Float64ValueConv.of(value);
    }

    @:to extern inline function toBasic(): Float {
        return go.Syntax.code("float64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Float64Value, b: Float64Value): Float64Value {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Float64Value, b: Float64Value): Float64Value {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Float64Value, b: Float64Value): Float64Value {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Float64Value, b: Float64Value): Float64Value {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Float64Value, b: Float64Value): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Float64Value, b: Float64Value): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Float64Value, b: Float64Value): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Float64Value, b: Float64Value): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

}

@:go.Type({ name: "float64Value", instanceName: "flag.float64Value", imports: ["flag"] })
private extern class _Float64Value {

    @:native("Get") function get(): (Dynamic);
    @:native("Set") function set(s: String): (go.Error);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "flag", instanceName: "flag.flag", imports: ["flag"] })
private extern class _Float64ValueConv {

    @:pure @:native("float64Value") static function of<T>(value: T): _Float64Value;

}