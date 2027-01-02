package go.debug.macho;

@:forward
@:go.Type({ name: "RelocTypeGeneric", instanceName: "macho.RelocTypeGeneric", imports: ["debug/macho"] })
extern abstract RelocTypeGeneric(_RelocTypeGeneric) from _RelocTypeGeneric to _RelocTypeGeneric {

    @:from static extern inline function fromBasic(value: go.GoInt): RelocTypeGeneric {
        return _RelocTypeGenericConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): RelocTypeGeneric {
        return _RelocTypeGenericConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: RelocTypeGeneric, b: RelocTypeGeneric): RelocTypeGeneric {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: RelocTypeGeneric, b: RelocTypeGeneric): RelocTypeGeneric {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: RelocTypeGeneric, b: RelocTypeGeneric): RelocTypeGeneric {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: RelocTypeGeneric, b: RelocTypeGeneric): RelocTypeGeneric {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: RelocTypeGeneric, b: RelocTypeGeneric): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: RelocTypeGeneric, b: RelocTypeGeneric): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: RelocTypeGeneric, b: RelocTypeGeneric): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: RelocTypeGeneric, b: RelocTypeGeneric): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: RelocTypeGeneric, b: RelocTypeGeneric): RelocTypeGeneric {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: RelocTypeGeneric, b: RelocTypeGeneric): RelocTypeGeneric {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: RelocTypeGeneric, b: RelocTypeGeneric): RelocTypeGeneric {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: RelocTypeGeneric, b: RelocTypeGeneric): RelocTypeGeneric {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "RelocTypeGeneric", instanceName: "macho.RelocTypeGeneric", imports: ["debug/macho"] })
private extern class _RelocTypeGeneric {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "macho", instanceName: "macho.macho", imports: ["debug/macho"] })
private extern class _RelocTypeGenericConv {

    @:pure @:native("RelocTypeGeneric") static function of<T>(value: T): _RelocTypeGeneric;

}