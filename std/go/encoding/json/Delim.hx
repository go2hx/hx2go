package go.encoding.json;

/**
    A Delim is a JSON array or object delimiter, one of [ ] { or }.
**/
@:forward
@:go.Type({ name: "Delim", instanceName: "json.Delim", imports: ["encoding/json"] })
extern abstract Delim(_Delim) from _Delim to _Delim {

    @:from static extern inline function fromBasic(value: go.Rune): Delim {
        return _DelimConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Delim {
        return _DelimConv.of(value);
    }

    @:to extern inline function toBasic(): go.Rune {
        return go.Syntax.code("rune({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Delim, b: Delim): Delim {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Delim, b: Delim): Delim {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Delim, b: Delim): Delim {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Delim, b: Delim): Delim {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Delim, b: Delim): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Delim, b: Delim): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Delim, b: Delim): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Delim, b: Delim): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Delim, b: Delim): Delim {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Delim, b: Delim): Delim {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Delim, b: Delim): Delim {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Delim, b: Delim): Delim {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Delim", instanceName: "json.Delim", imports: ["encoding/json"] })
private extern class _Delim {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "json", instanceName: "json.json", imports: ["encoding/json"] })
private extern class _DelimConv {

    @:pure @:native("Delim") static function of<T>(value: T): _Delim;

}