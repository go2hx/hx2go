package go.net.http.httputil;

@:forward
@:go.Type({ name: "neverEnding", instanceName: "httputil.neverEnding", imports: ["net/http/httputil"] })
extern abstract NeverEnding(_NeverEnding) from _NeverEnding to _NeverEnding {

    @:from static extern inline function fromBasic(value: go.Byte): NeverEnding {
        return _NeverEndingConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): NeverEnding {
        return _NeverEndingConv.of(value);
    }

    @:to extern inline function toBasic(): go.Byte {
        return go.Syntax.code("byte({0})", this);
    }

    @:op(A + B) static extern inline function add(a: NeverEnding, b: NeverEnding): NeverEnding {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: NeverEnding, b: NeverEnding): NeverEnding {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: NeverEnding, b: NeverEnding): NeverEnding {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: NeverEnding, b: NeverEnding): NeverEnding {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: NeverEnding, b: NeverEnding): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: NeverEnding, b: NeverEnding): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: NeverEnding, b: NeverEnding): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: NeverEnding, b: NeverEnding): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: NeverEnding, b: NeverEnding): NeverEnding {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: NeverEnding, b: NeverEnding): NeverEnding {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: NeverEnding, b: NeverEnding): NeverEnding {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: NeverEnding, b: NeverEnding): NeverEnding {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "neverEnding", instanceName: "httputil.neverEnding", imports: ["net/http/httputil"] })
private extern class _NeverEnding {

    @:native("Read") function read(p: go.Slice<go.Byte>): (go.Result<go.GoInt>);

}

@:go.Type({ name: "httputil", instanceName: "httputil.httputil", imports: ["net/http/httputil"] })
private extern class _NeverEndingConv {

    @:pure @:native("neverEnding") static function of<T>(value: T): _NeverEnding;

}