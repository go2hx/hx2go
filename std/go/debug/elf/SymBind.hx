package go.debug.elf;

/**
    Symbol Binding - ELFNN_ST_BIND - st_info
**/
@:forward
@:go.Type({ name: "SymBind", instanceName: "elf.SymBind", imports: ["debug/elf"] })
extern abstract SymBind(_SymBind) from _SymBind to _SymBind {

    @:from static extern inline function fromBasic(value: go.GoInt): SymBind {
        return _SymBindConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): SymBind {
        return _SymBindConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: SymBind, b: SymBind): SymBind {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: SymBind, b: SymBind): SymBind {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: SymBind, b: SymBind): SymBind {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: SymBind, b: SymBind): SymBind {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: SymBind, b: SymBind): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: SymBind, b: SymBind): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: SymBind, b: SymBind): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: SymBind, b: SymBind): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: SymBind, b: SymBind): SymBind {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: SymBind, b: SymBind): SymBind {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: SymBind, b: SymBind): SymBind {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: SymBind, b: SymBind): SymBind {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "SymBind", instanceName: "elf.SymBind", imports: ["debug/elf"] })
private extern class _SymBind {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _SymBindConv {

    @:pure @:native("SymBind") static function of<T>(value: T): _SymBind;

}