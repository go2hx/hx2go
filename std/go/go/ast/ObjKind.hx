package go.go.ast;

/**
    ObjKind describes what an [Object] represents.
**/
@:forward
@:go.Type({ name: "ObjKind", instanceName: "ast.ObjKind", imports: ["go/ast"] })
extern abstract ObjKind(_ObjKind) from _ObjKind to _ObjKind {

    @:from static extern inline function fromBasic(value: go.GoInt): ObjKind {
        return _ObjKindConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): ObjKind {
        return _ObjKindConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: ObjKind, b: ObjKind): ObjKind {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: ObjKind, b: ObjKind): ObjKind {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: ObjKind, b: ObjKind): ObjKind {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: ObjKind, b: ObjKind): ObjKind {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: ObjKind, b: ObjKind): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: ObjKind, b: ObjKind): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: ObjKind, b: ObjKind): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: ObjKind, b: ObjKind): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: ObjKind, b: ObjKind): ObjKind {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: ObjKind, b: ObjKind): ObjKind {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: ObjKind, b: ObjKind): ObjKind {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: ObjKind, b: ObjKind): ObjKind {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "ObjKind", instanceName: "ast.ObjKind", imports: ["go/ast"] })
private extern class _ObjKind {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "ast", instanceName: "ast.ast", imports: ["go/ast"] })
private extern class _ObjKindConv {

    @:pure @:native("ObjKind") static function of<T>(value: T): _ObjKind;

}