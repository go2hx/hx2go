package go.net;

@:forward
@:go.Type({ name: "addrinfoErrno", instanceName: "net.addrinfoErrno", imports: ["net"] })
extern abstract AddrinfoErrno(_AddrinfoErrno) from _AddrinfoErrno to _AddrinfoErrno {

    @:from static extern inline function fromBasic(value: go.GoInt): AddrinfoErrno {
        return _AddrinfoErrnoConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): AddrinfoErrno {
        return _AddrinfoErrnoConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: AddrinfoErrno, b: AddrinfoErrno): AddrinfoErrno {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: AddrinfoErrno, b: AddrinfoErrno): AddrinfoErrno {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: AddrinfoErrno, b: AddrinfoErrno): AddrinfoErrno {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: AddrinfoErrno, b: AddrinfoErrno): AddrinfoErrno {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: AddrinfoErrno, b: AddrinfoErrno): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: AddrinfoErrno, b: AddrinfoErrno): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: AddrinfoErrno, b: AddrinfoErrno): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: AddrinfoErrno, b: AddrinfoErrno): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: AddrinfoErrno, b: AddrinfoErrno): AddrinfoErrno {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: AddrinfoErrno, b: AddrinfoErrno): AddrinfoErrno {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: AddrinfoErrno, b: AddrinfoErrno): AddrinfoErrno {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: AddrinfoErrno, b: AddrinfoErrno): AddrinfoErrno {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "addrinfoErrno", instanceName: "net.addrinfoErrno", imports: ["net"] })
private extern class _AddrinfoErrno {

    @:native("Error") function error(): (String);
    @:native("Temporary") function temporary(): (Bool);
    @:native("Timeout") function timeout(): (Bool);

}

@:go.Type({ name: "net", instanceName: "net.net", imports: ["net"] })
private extern class _AddrinfoErrnoConv {

    @:pure @:native("addrinfoErrno") static function of<T>(value: T): _AddrinfoErrno;

}