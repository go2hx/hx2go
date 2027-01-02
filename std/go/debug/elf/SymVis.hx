package go.debug.elf;

/**
    Symbol visibility - ELFNN_ST_VISIBILITY - st_other
**/
@:forward
@:go.Type({ name: "SymVis", instanceName: "elf.SymVis", imports: ["debug/elf"] })
extern abstract SymVis(_SymVis) from _SymVis to _SymVis {

    @:from static extern inline function fromBasic(value: go.GoInt): SymVis {
        return _SymVisConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): SymVis {
        return _SymVisConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: SymVis, b: SymVis): SymVis {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: SymVis, b: SymVis): SymVis {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: SymVis, b: SymVis): SymVis {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: SymVis, b: SymVis): SymVis {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: SymVis, b: SymVis): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: SymVis, b: SymVis): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: SymVis, b: SymVis): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: SymVis, b: SymVis): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: SymVis, b: SymVis): SymVis {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: SymVis, b: SymVis): SymVis {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: SymVis, b: SymVis): SymVis {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: SymVis, b: SymVis): SymVis {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "SymVis", instanceName: "elf.SymVis", imports: ["debug/elf"] })
private extern class _SymVis {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _SymVisConv {

    @:pure @:native("SymVis") static function of<T>(value: T): _SymVis;

}