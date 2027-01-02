package go.reflect;

/**
    ChanDir represents a channel type's direction.
**/
@:forward
@:go.Type({ name: "ChanDir", instanceName: "reflect.ChanDir", imports: ["reflect"] })
extern abstract ChanDir(_ChanDir) from _ChanDir to _ChanDir {

    @:from static extern inline function fromBasic(value: go.GoInt): ChanDir {
        return _ChanDirConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): ChanDir {
        return _ChanDirConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: ChanDir, b: ChanDir): ChanDir {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: ChanDir, b: ChanDir): ChanDir {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: ChanDir, b: ChanDir): ChanDir {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: ChanDir, b: ChanDir): ChanDir {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: ChanDir, b: ChanDir): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: ChanDir, b: ChanDir): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: ChanDir, b: ChanDir): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: ChanDir, b: ChanDir): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: ChanDir, b: ChanDir): ChanDir {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: ChanDir, b: ChanDir): ChanDir {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: ChanDir, b: ChanDir): ChanDir {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: ChanDir, b: ChanDir): ChanDir {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "ChanDir", instanceName: "reflect.ChanDir", imports: ["reflect"] })
private extern class _ChanDir {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "reflect", instanceName: "reflect.reflect", imports: ["reflect"] })
private extern class _ChanDirConv {

    @:pure @:native("ChanDir") static function of<T>(value: T): _ChanDir;

}