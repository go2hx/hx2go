package go.go.types;

@:forward
@:go.Type({ name: "atPos", instanceName: "types.atPos", imports: ["go/types"] })
extern abstract AtPos(_AtPos) from _AtPos to _AtPos {

    @:from static extern inline function fromBasic(value: go.GoInt): AtPos {
        return _AtPosConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): AtPos {
        return _AtPosConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: AtPos, b: AtPos): AtPos {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: AtPos, b: AtPos): AtPos {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: AtPos, b: AtPos): AtPos {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: AtPos, b: AtPos): AtPos {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: AtPos, b: AtPos): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: AtPos, b: AtPos): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: AtPos, b: AtPos): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: AtPos, b: AtPos): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: AtPos, b: AtPos): AtPos {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: AtPos, b: AtPos): AtPos {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: AtPos, b: AtPos): AtPos {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: AtPos, b: AtPos): AtPos {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "atPos", instanceName: "types.atPos", imports: ["go/types"] })
private extern class _AtPos {

    @:native("Pos") function pos(): (go.go.token.Pos);

}

@:go.Type({ name: "types", instanceName: "types.types", imports: ["go/types"] })
private extern class _AtPosConv {

    @:pure @:native("atPos") static function of<T>(value: T): _AtPos;

}