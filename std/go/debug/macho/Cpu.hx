package go.debug.macho;

/**
    A Cpu is a Mach-O cpu type.
**/
@:forward
@:go.Type({ name: "Cpu", instanceName: "macho.Cpu", imports: ["debug/macho"] })
extern abstract Cpu(_Cpu) from _Cpu to _Cpu {

    @:from static extern inline function fromBasic(value: go.UInt32): Cpu {
        return _CpuConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Cpu {
        return _CpuConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Cpu, b: Cpu): Cpu {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Cpu, b: Cpu): Cpu {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Cpu, b: Cpu): Cpu {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Cpu, b: Cpu): Cpu {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Cpu, b: Cpu): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Cpu, b: Cpu): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Cpu, b: Cpu): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Cpu, b: Cpu): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Cpu, b: Cpu): Cpu {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Cpu, b: Cpu): Cpu {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Cpu, b: Cpu): Cpu {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Cpu, b: Cpu): Cpu {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Cpu", instanceName: "macho.Cpu", imports: ["debug/macho"] })
private extern class _Cpu {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "macho", instanceName: "macho.macho", imports: ["debug/macho"] })
private extern class _CpuConv {

    @:pure @:native("Cpu") static function of<T>(value: T): _Cpu;

}