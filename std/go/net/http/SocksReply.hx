package go.net.http;

@:forward
@:go.Type({ name: "socksReply", instanceName: "http.socksReply", imports: ["net/http"] })
extern abstract SocksReply(_SocksReply) from _SocksReply to _SocksReply {

    @:from static extern inline function fromBasic(value: go.GoInt): SocksReply {
        return _SocksReplyConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): SocksReply {
        return _SocksReplyConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: SocksReply, b: SocksReply): SocksReply {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: SocksReply, b: SocksReply): SocksReply {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: SocksReply, b: SocksReply): SocksReply {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: SocksReply, b: SocksReply): SocksReply {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: SocksReply, b: SocksReply): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: SocksReply, b: SocksReply): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: SocksReply, b: SocksReply): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: SocksReply, b: SocksReply): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: SocksReply, b: SocksReply): SocksReply {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: SocksReply, b: SocksReply): SocksReply {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: SocksReply, b: SocksReply): SocksReply {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: SocksReply, b: SocksReply): SocksReply {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "socksReply", instanceName: "http.socksReply", imports: ["net/http"] })
private extern class _SocksReply {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "http", instanceName: "http.http", imports: ["net/http"] })
private extern class _SocksReplyConv {

    @:pure @:native("socksReply") static function of<T>(value: T): _SocksReply;

}