package go.debug.macho;

@:forward
@:go.Type({ name: "RelocTypeX86_64", instanceName: "macho.RelocTypeX86_64", imports: ["debug/macho"] })
extern abstract RelocTypeX86_64(_RelocTypeX86_64) from _RelocTypeX86_64 to _RelocTypeX86_64 {

    @:from static extern inline function fromBasic(value: go.GoInt): RelocTypeX86_64 {
        return _RelocTypeX86_64Conv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): RelocTypeX86_64 {
        return _RelocTypeX86_64Conv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: RelocTypeX86_64, b: RelocTypeX86_64): RelocTypeX86_64 {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: RelocTypeX86_64, b: RelocTypeX86_64): RelocTypeX86_64 {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: RelocTypeX86_64, b: RelocTypeX86_64): RelocTypeX86_64 {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: RelocTypeX86_64, b: RelocTypeX86_64): RelocTypeX86_64 {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: RelocTypeX86_64, b: RelocTypeX86_64): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: RelocTypeX86_64, b: RelocTypeX86_64): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: RelocTypeX86_64, b: RelocTypeX86_64): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: RelocTypeX86_64, b: RelocTypeX86_64): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: RelocTypeX86_64, b: RelocTypeX86_64): RelocTypeX86_64 {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: RelocTypeX86_64, b: RelocTypeX86_64): RelocTypeX86_64 {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: RelocTypeX86_64, b: RelocTypeX86_64): RelocTypeX86_64 {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: RelocTypeX86_64, b: RelocTypeX86_64): RelocTypeX86_64 {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "RelocTypeX86_64", instanceName: "macho.RelocTypeX86_64", imports: ["debug/macho"] })
private extern class _RelocTypeX86_64 {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "macho", instanceName: "macho.macho", imports: ["debug/macho"] })
private extern class _RelocTypeX86_64Conv {

    @:pure @:native("RelocTypeX86_64") static function of<T>(value: T): _RelocTypeX86_64;

}