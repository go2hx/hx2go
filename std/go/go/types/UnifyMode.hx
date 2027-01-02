package go.go.types;

@:forward
@:go.Type({ name: "unifyMode", instanceName: "types.unifyMode", imports: ["go/types"] })
extern abstract UnifyMode(_UnifyMode) from _UnifyMode to _UnifyMode {

    @:from static extern inline function fromBasic(value: go.GoUInt): UnifyMode {
        return _UnifyModeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): UnifyMode {
        return _UnifyModeConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoUInt {
        return go.Syntax.code("uint({0})", this);
    }

    @:op(A + B) static extern inline function add(a: UnifyMode, b: UnifyMode): UnifyMode {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: UnifyMode, b: UnifyMode): UnifyMode {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: UnifyMode, b: UnifyMode): UnifyMode {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: UnifyMode, b: UnifyMode): UnifyMode {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: UnifyMode, b: UnifyMode): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: UnifyMode, b: UnifyMode): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: UnifyMode, b: UnifyMode): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: UnifyMode, b: UnifyMode): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: UnifyMode, b: UnifyMode): UnifyMode {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: UnifyMode, b: UnifyMode): UnifyMode {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: UnifyMode, b: UnifyMode): UnifyMode {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: UnifyMode, b: UnifyMode): UnifyMode {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "unifyMode", instanceName: "types.unifyMode", imports: ["go/types"] })
private extern class _UnifyMode {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "types", instanceName: "types.types", imports: ["go/types"] })
private extern class _UnifyModeConv {

    @:pure @:native("unifyMode") static function of<T>(value: T): _UnifyMode;

}