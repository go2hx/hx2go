package go.encoding.ascii85;

@:forward
@:go.Type({ name: "CorruptInputError", instanceName: "ascii85.CorruptInputError", imports: ["encoding/ascii85"] })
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

@:go.Type({ name: "CorruptInputError", instanceName: "ascii85.CorruptInputError", imports: ["encoding/ascii85"] })
private extern class _CorruptInputError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "ascii85", instanceName: "ascii85.ascii85", imports: ["encoding/ascii85"] })
private extern class _CorruptInputErrorConv {

    @:pure @:native("CorruptInputError") static function of<T>(value: T): _CorruptInputError;

}