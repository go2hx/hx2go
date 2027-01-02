package go.net;

@:forward
@:go.Type({ name: "Flags", instanceName: "net.Flags", imports: ["net"] })
extern abstract Flags(_Flags) from _Flags to _Flags {

    @:from static extern inline function fromBasic(value: go.GoUInt): Flags {
        return _FlagsConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Flags {
        return _FlagsConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoUInt {
        return go.Syntax.code("uint({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Flags, b: Flags): Flags {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Flags, b: Flags): Flags {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Flags, b: Flags): Flags {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Flags, b: Flags): Flags {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Flags, b: Flags): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Flags, b: Flags): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Flags, b: Flags): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Flags, b: Flags): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Flags, b: Flags): Flags {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Flags, b: Flags): Flags {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Flags, b: Flags): Flags {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Flags, b: Flags): Flags {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Flags", instanceName: "net.Flags", imports: ["net"] })
private extern class _Flags {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "net", instanceName: "net.net", imports: ["net"] })
private extern class _FlagsConv {

    @:pure @:native("Flags") static function of<T>(value: T): _Flags;

}