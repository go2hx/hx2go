package go.go.constant;

@:forward
@:go.Type({ name: "int64Val", instanceName: "constant.int64Val", imports: ["go/constant"] })
extern abstract Int64Val(_Int64Val) from _Int64Val to _Int64Val {

    @:from static extern inline function fromBasic(value: go.Int64): Int64Val {
        return _Int64ValConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Int64Val {
        return _Int64ValConv.of(value);
    }

    @:to extern inline function toBasic(): go.Int64 {
        return go.Syntax.code("int64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Int64Val, b: Int64Val): Int64Val {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Int64Val, b: Int64Val): Int64Val {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Int64Val, b: Int64Val): Int64Val {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Int64Val, b: Int64Val): Int64Val {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Int64Val, b: Int64Val): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Int64Val, b: Int64Val): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Int64Val, b: Int64Val): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Int64Val, b: Int64Val): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Int64Val, b: Int64Val): Int64Val {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Int64Val, b: Int64Val): Int64Val {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Int64Val, b: Int64Val): Int64Val {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Int64Val, b: Int64Val): Int64Val {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "int64Val", instanceName: "constant.int64Val", imports: ["go/constant"] })
private extern class _Int64Val {

    @:native("ExactString") function exactString(): (String);
    @:native("Kind") function kind(): (go.go.constant.Kind);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "constant", instanceName: "constant.constant", imports: ["go/constant"] })
private extern class _Int64ValConv {

    @:pure @:native("int64Val") static function of<T>(value: T): _Int64Val;

}