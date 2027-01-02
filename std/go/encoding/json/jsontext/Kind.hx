package go.encoding.json.jsontext;

/**
    A Kind represents the kind of a JSON token.
    
    A Kind is a single byte, which is conveniently the first byte of that
    kind's symbol in the grammar (except for numbers, which are always represented
    with '0').
**/
@:forward
@:go.Type({ name: "Kind", instanceName: "jsontext.Kind", imports: ["encoding/json/jsontext"] })
extern abstract Kind(_Kind) from _Kind to _Kind {

    @:from static extern inline function fromBasic(value: go.Byte): Kind {
        return _KindConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Kind {
        return _KindConv.of(value);
    }

    @:to extern inline function toBasic(): go.Byte {
        return go.Syntax.code("byte({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Kind, b: Kind): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Kind, b: Kind): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Kind, b: Kind): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Kind, b: Kind): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Kind", instanceName: "jsontext.Kind", imports: ["encoding/json/jsontext"] })
private extern class _Kind {

    /**
        String returns a string representation of k.
    **/
    @:native("String") function string(): (String);

}

@:go.Type({ name: "jsontext", instanceName: "jsontext.jsontext", imports: ["encoding/json/jsontext"] })
private extern class _KindConv {

    @:pure @:native("Kind") static function of<T>(value: T): _Kind;

}