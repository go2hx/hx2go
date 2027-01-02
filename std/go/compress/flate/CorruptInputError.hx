package go.compress.flate;

/**
    A CorruptInputError reports the presence of corrupt input at a given offset.
**/
@:forward
@:go.Type({ name: "CorruptInputError", instanceName: "flate.CorruptInputError", imports: ["compress/flate"] })
extern abstract CorruptInputError(_CorruptInputError) from _CorruptInputError to _CorruptInputError {

    @:from static extern inline function fromBasic(value: go.Int64): CorruptInputError {
        return _CorruptInputErrorConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): CorruptInputError {
        return _CorruptInputErrorConv.of(value);
    }

    @:to extern inline function toBasic(): go.Int64 {
        return go.Syntax.code("int64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: CorruptInputError, b: CorruptInputError): CorruptInputError {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: CorruptInputError, b: CorruptInputError): CorruptInputError {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: CorruptInputError, b: CorruptInputError): CorruptInputError {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: CorruptInputError, b: CorruptInputError): CorruptInputError {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: CorruptInputError, b: CorruptInputError): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: CorruptInputError, b: CorruptInputError): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: CorruptInputError, b: CorruptInputError): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: CorruptInputError, b: CorruptInputError): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: CorruptInputError, b: CorruptInputError): CorruptInputError {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: CorruptInputError, b: CorruptInputError): CorruptInputError {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: CorruptInputError, b: CorruptInputError): CorruptInputError {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: CorruptInputError, b: CorruptInputError): CorruptInputError {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "CorruptInputError", instanceName: "flate.CorruptInputError", imports: ["compress/flate"] })
private extern class _CorruptInputError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "flate", instanceName: "flate.flate", imports: ["compress/flate"] })
private extern class _CorruptInputErrorConv {

    @:pure @:native("CorruptInputError") static function of<T>(value: T): _CorruptInputError;

}