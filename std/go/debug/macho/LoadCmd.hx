package go.debug.macho;

/**
    A LoadCmd is a Mach-O load command.
**/
@:forward
@:go.Type({ name: "LoadCmd", instanceName: "macho.LoadCmd", imports: ["debug/macho"] })
extern abstract LoadCmd(_LoadCmd) from _LoadCmd to _LoadCmd {

    @:from static extern inline function fromBasic(value: go.UInt32): LoadCmd {
        return _LoadCmdConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): LoadCmd {
        return _LoadCmdConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
    }

    @:op(A + B) static extern inline function add(a: LoadCmd, b: LoadCmd): LoadCmd {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: LoadCmd, b: LoadCmd): LoadCmd {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: LoadCmd, b: LoadCmd): LoadCmd {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: LoadCmd, b: LoadCmd): LoadCmd {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: LoadCmd, b: LoadCmd): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: LoadCmd, b: LoadCmd): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: LoadCmd, b: LoadCmd): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: LoadCmd, b: LoadCmd): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: LoadCmd, b: LoadCmd): LoadCmd {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: LoadCmd, b: LoadCmd): LoadCmd {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: LoadCmd, b: LoadCmd): LoadCmd {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: LoadCmd, b: LoadCmd): LoadCmd {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "LoadCmd", instanceName: "macho.LoadCmd", imports: ["debug/macho"] })
private extern class _LoadCmd {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "macho", instanceName: "macho.macho", imports: ["debug/macho"] })
private extern class _LoadCmdConv {

    @:pure @:native("LoadCmd") static function of<T>(value: T): _LoadCmd;

}