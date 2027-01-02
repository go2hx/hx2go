package go.debug.elf;

/**
    Machine is found in Header.Machine.
**/
@:forward
@:go.Type({ name: "Machine", instanceName: "elf.Machine", imports: ["debug/elf"] })
extern abstract Machine(_Machine) from _Machine to _Machine {

    @:from static extern inline function fromBasic(value: go.UInt16): Machine {
        return _MachineConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Machine {
        return _MachineConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt16 {
        return go.Syntax.code("uint16({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Machine, b: Machine): Machine {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Machine, b: Machine): Machine {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Machine, b: Machine): Machine {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Machine, b: Machine): Machine {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Machine, b: Machine): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Machine, b: Machine): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Machine, b: Machine): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Machine, b: Machine): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Machine, b: Machine): Machine {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Machine, b: Machine): Machine {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Machine, b: Machine): Machine {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Machine, b: Machine): Machine {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Machine", instanceName: "elf.Machine", imports: ["debug/elf"] })
private extern class _Machine {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _MachineConv {

    @:pure @:native("Machine") static function of<T>(value: T): _Machine;

}