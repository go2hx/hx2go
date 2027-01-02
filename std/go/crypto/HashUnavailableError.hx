package go.crypto;

@:forward
@:go.Type({ name: "hashUnavailableError", instanceName: "crypto.hashUnavailableError", imports: ["crypto"] })
extern abstract HashUnavailableError(_HashUnavailableError) from _HashUnavailableError to _HashUnavailableError {

    @:from static extern inline function fromBasic(value: go.GoUInt): HashUnavailableError {
        return _HashUnavailableErrorConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): HashUnavailableError {
        return _HashUnavailableErrorConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoUInt {
        return go.Syntax.code("uint({0})", this);
    }

    @:op(A + B) static extern inline function add(a: HashUnavailableError, b: HashUnavailableError): HashUnavailableError {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: HashUnavailableError, b: HashUnavailableError): HashUnavailableError {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: HashUnavailableError, b: HashUnavailableError): HashUnavailableError {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: HashUnavailableError, b: HashUnavailableError): HashUnavailableError {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: HashUnavailableError, b: HashUnavailableError): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: HashUnavailableError, b: HashUnavailableError): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: HashUnavailableError, b: HashUnavailableError): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: HashUnavailableError, b: HashUnavailableError): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: HashUnavailableError, b: HashUnavailableError): HashUnavailableError {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: HashUnavailableError, b: HashUnavailableError): HashUnavailableError {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: HashUnavailableError, b: HashUnavailableError): HashUnavailableError {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: HashUnavailableError, b: HashUnavailableError): HashUnavailableError {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "hashUnavailableError", instanceName: "crypto.hashUnavailableError", imports: ["crypto"] })
private extern class _HashUnavailableError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "crypto", instanceName: "crypto.crypto", imports: ["crypto"] })
private extern class _HashUnavailableErrorConv {

    @:pure @:native("hashUnavailableError") static function of<T>(value: T): _HashUnavailableError;

}