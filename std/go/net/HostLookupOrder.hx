package go.net;

@:forward
@:go.Type({ name: "hostLookupOrder", instanceName: "net.hostLookupOrder", imports: ["net"] })
extern abstract HostLookupOrder(_HostLookupOrder) from _HostLookupOrder to _HostLookupOrder {

    @:from static extern inline function fromBasic(value: go.GoInt): HostLookupOrder {
        return _HostLookupOrderConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): HostLookupOrder {
        return _HostLookupOrderConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: HostLookupOrder, b: HostLookupOrder): HostLookupOrder {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: HostLookupOrder, b: HostLookupOrder): HostLookupOrder {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: HostLookupOrder, b: HostLookupOrder): HostLookupOrder {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: HostLookupOrder, b: HostLookupOrder): HostLookupOrder {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: HostLookupOrder, b: HostLookupOrder): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: HostLookupOrder, b: HostLookupOrder): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: HostLookupOrder, b: HostLookupOrder): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: HostLookupOrder, b: HostLookupOrder): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: HostLookupOrder, b: HostLookupOrder): HostLookupOrder {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: HostLookupOrder, b: HostLookupOrder): HostLookupOrder {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: HostLookupOrder, b: HostLookupOrder): HostLookupOrder {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: HostLookupOrder, b: HostLookupOrder): HostLookupOrder {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "hostLookupOrder", instanceName: "net.hostLookupOrder", imports: ["net"] })
private extern class _HostLookupOrder {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "net", instanceName: "net.net", imports: ["net"] })
private extern class _HostLookupOrderConv {

    @:pure @:native("hostLookupOrder") static function of<T>(value: T): _HostLookupOrder;

}