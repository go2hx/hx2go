package go.text.template.parse;

/**
    Pos represents a byte position in the original input text from which
    this template was parsed.
**/
@:forward
@:go.Type({ name: "Pos", instanceName: "parse.Pos", imports: ["text/template/parse"] })
extern abstract Pos(_Pos) from _Pos to _Pos {

    @:from static extern inline function fromBasic(value: go.GoInt): Pos {
        return _PosConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Pos {
        return _PosConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Pos, b: Pos): Pos {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Pos, b: Pos): Pos {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Pos, b: Pos): Pos {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Pos, b: Pos): Pos {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Pos, b: Pos): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Pos, b: Pos): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Pos, b: Pos): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Pos, b: Pos): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Pos, b: Pos): Pos {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Pos, b: Pos): Pos {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Pos, b: Pos): Pos {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Pos, b: Pos): Pos {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Pos", instanceName: "parse.Pos", imports: ["text/template/parse"] })
private extern class _Pos {

    @:native("Position") function position(): (go.text.template.parse.Pos);

}

@:go.Type({ name: "parse", instanceName: "parse.parse", imports: ["text/template/parse"] })
private extern class _PosConv {

    @:pure @:native("Pos") static function of<T>(value: T): _Pos;

}