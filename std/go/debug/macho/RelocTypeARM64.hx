package go.debug.macho;

@:forward
@:go.Type({ name: "RelocTypeARM64", instanceName: "macho.RelocTypeARM64", imports: ["debug/macho"] })
extern abstract RelocTypeARM64(_RelocTypeARM64) from _RelocTypeARM64 to _RelocTypeARM64 {

    @:from static extern inline function fromBasic(value: go.GoInt): RelocTypeARM64 {
        return _RelocTypeARM64Conv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): RelocTypeARM64 {
        return _RelocTypeARM64Conv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: RelocTypeARM64, b: RelocTypeARM64): RelocTypeARM64 {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: RelocTypeARM64, b: RelocTypeARM64): RelocTypeARM64 {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: RelocTypeARM64, b: RelocTypeARM64): RelocTypeARM64 {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: RelocTypeARM64, b: RelocTypeARM64): RelocTypeARM64 {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: RelocTypeARM64, b: RelocTypeARM64): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: RelocTypeARM64, b: RelocTypeARM64): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: RelocTypeARM64, b: RelocTypeARM64): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: RelocTypeARM64, b: RelocTypeARM64): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: RelocTypeARM64, b: RelocTypeARM64): RelocTypeARM64 {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: RelocTypeARM64, b: RelocTypeARM64): RelocTypeARM64 {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: RelocTypeARM64, b: RelocTypeARM64): RelocTypeARM64 {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: RelocTypeARM64, b: RelocTypeARM64): RelocTypeARM64 {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "RelocTypeARM64", instanceName: "macho.RelocTypeARM64", imports: ["debug/macho"] })
private extern class _RelocTypeARM64 {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "macho", instanceName: "macho.macho", imports: ["debug/macho"] })
private extern class _RelocTypeARM64Conv {

    @:pure @:native("RelocTypeARM64") static function of<T>(value: T): _RelocTypeARM64;

}