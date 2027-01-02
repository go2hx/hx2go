package go.go.types;

/**
    A VarKind discriminates the various kinds of variables.
**/
@:forward
@:go.Type({ name: "VarKind", instanceName: "types.VarKind", imports: ["go/types"] })
extern abstract VarKind(_VarKind) from _VarKind to _VarKind {

    @:from static extern inline function fromBasic(value: go.UInt8): VarKind {
        return _VarKindConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): VarKind {
        return _VarKindConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: VarKind, b: VarKind): VarKind {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: VarKind, b: VarKind): VarKind {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: VarKind, b: VarKind): VarKind {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: VarKind, b: VarKind): VarKind {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: VarKind, b: VarKind): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: VarKind, b: VarKind): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: VarKind, b: VarKind): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: VarKind, b: VarKind): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: VarKind, b: VarKind): VarKind {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: VarKind, b: VarKind): VarKind {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: VarKind, b: VarKind): VarKind {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: VarKind, b: VarKind): VarKind {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "VarKind", instanceName: "types.VarKind", imports: ["go/types"] })
private extern class _VarKind {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "types", instanceName: "types.types", imports: ["go/types"] })
private extern class _VarKindConv {

    @:pure @:native("VarKind") static function of<T>(value: T): _VarKind;

}