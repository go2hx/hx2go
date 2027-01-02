package go.net.http;

/**
    A ConnState represents the state of a client connection to a server.
    It's used by the optional [Server.ConnState] hook.
**/
@:forward
@:go.Type({ name: "ConnState", instanceName: "http.ConnState", imports: ["net/http"] })
extern abstract ConnState(_ConnState) from _ConnState to _ConnState {

    @:from static extern inline function fromBasic(value: go.GoInt): ConnState {
        return _ConnStateConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): ConnState {
        return _ConnStateConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: ConnState, b: ConnState): ConnState {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: ConnState, b: ConnState): ConnState {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: ConnState, b: ConnState): ConnState {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: ConnState, b: ConnState): ConnState {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: ConnState, b: ConnState): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: ConnState, b: ConnState): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: ConnState, b: ConnState): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: ConnState, b: ConnState): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: ConnState, b: ConnState): ConnState {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: ConnState, b: ConnState): ConnState {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: ConnState, b: ConnState): ConnState {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: ConnState, b: ConnState): ConnState {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "ConnState", instanceName: "http.ConnState", imports: ["net/http"] })
private extern class _ConnState {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "http", instanceName: "http.http", imports: ["net/http"] })
private extern class _ConnStateConv {

    @:pure @:native("ConnState") static function of<T>(value: T): _ConnState;

}