package go.net.http;

@:forward
@:go.Type({ name: "socksCommand", instanceName: "http.socksCommand", imports: ["net/http"] })
extern abstract SocksCommand(_SocksCommand) from _SocksCommand to _SocksCommand {

    @:from static extern inline function fromBasic(value: go.GoInt): SocksCommand {
        return _SocksCommandConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): SocksCommand {
        return _SocksCommandConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: SocksCommand, b: SocksCommand): SocksCommand {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: SocksCommand, b: SocksCommand): SocksCommand {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: SocksCommand, b: SocksCommand): SocksCommand {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: SocksCommand, b: SocksCommand): SocksCommand {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: SocksCommand, b: SocksCommand): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: SocksCommand, b: SocksCommand): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: SocksCommand, b: SocksCommand): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: SocksCommand, b: SocksCommand): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: SocksCommand, b: SocksCommand): SocksCommand {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: SocksCommand, b: SocksCommand): SocksCommand {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: SocksCommand, b: SocksCommand): SocksCommand {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: SocksCommand, b: SocksCommand): SocksCommand {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "socksCommand", instanceName: "http.socksCommand", imports: ["net/http"] })
private extern class _SocksCommand {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "http", instanceName: "http.http", imports: ["net/http"] })
private extern class _SocksCommandConv {

    @:pure @:native("socksCommand") static function of<T>(value: T): _SocksCommand;

}