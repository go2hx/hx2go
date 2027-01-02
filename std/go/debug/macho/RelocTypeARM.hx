package go.debug.macho;

@:forward
@:go.Type({ name: "RelocTypeARM", instanceName: "macho.RelocTypeARM", imports: ["debug/macho"] })
extern abstract RelocTypeARM(_RelocTypeARM) from _RelocTypeARM to _RelocTypeARM {

    @:from static extern inline function fromBasic(value: go.GoInt): RelocTypeARM {
        return _RelocTypeARMConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): RelocTypeARM {
        return _RelocTypeARMConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: RelocTypeARM, b: RelocTypeARM): RelocTypeARM {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: RelocTypeARM, b: RelocTypeARM): RelocTypeARM {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: RelocTypeARM, b: RelocTypeARM): RelocTypeARM {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: RelocTypeARM, b: RelocTypeARM): RelocTypeARM {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: RelocTypeARM, b: RelocTypeARM): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: RelocTypeARM, b: RelocTypeARM): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: RelocTypeARM, b: RelocTypeARM): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: RelocTypeARM, b: RelocTypeARM): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: RelocTypeARM, b: RelocTypeARM): RelocTypeARM {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: RelocTypeARM, b: RelocTypeARM): RelocTypeARM {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: RelocTypeARM, b: RelocTypeARM): RelocTypeARM {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: RelocTypeARM, b: RelocTypeARM): RelocTypeARM {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "RelocTypeARM", instanceName: "macho.RelocTypeARM", imports: ["debug/macho"] })
private extern class _RelocTypeARM {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "macho", instanceName: "macho.macho", imports: ["debug/macho"] })
private extern class _RelocTypeARMConv {

    @:pure @:native("RelocTypeARM") static function of<T>(value: T): _RelocTypeARM;

}