package go.os.user;

/**
    UnknownUserIdError is returned by [LookupId] when a user cannot be found.
**/
@:forward
@:go.Type({ name: "UnknownUserIdError", instanceName: "user.UnknownUserIdError", imports: ["os/user"] })
extern abstract UnknownUserIdError(_UnknownUserIdError) from _UnknownUserIdError to _UnknownUserIdError {

    @:from static extern inline function fromBasic(value: go.GoInt): UnknownUserIdError {
        return _UnknownUserIdErrorConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): UnknownUserIdError {
        return _UnknownUserIdErrorConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: UnknownUserIdError, b: UnknownUserIdError): UnknownUserIdError {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: UnknownUserIdError, b: UnknownUserIdError): UnknownUserIdError {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: UnknownUserIdError, b: UnknownUserIdError): UnknownUserIdError {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: UnknownUserIdError, b: UnknownUserIdError): UnknownUserIdError {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: UnknownUserIdError, b: UnknownUserIdError): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: UnknownUserIdError, b: UnknownUserIdError): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: UnknownUserIdError, b: UnknownUserIdError): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: UnknownUserIdError, b: UnknownUserIdError): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: UnknownUserIdError, b: UnknownUserIdError): UnknownUserIdError {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: UnknownUserIdError, b: UnknownUserIdError): UnknownUserIdError {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: UnknownUserIdError, b: UnknownUserIdError): UnknownUserIdError {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: UnknownUserIdError, b: UnknownUserIdError): UnknownUserIdError {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "UnknownUserIdError", instanceName: "user.UnknownUserIdError", imports: ["os/user"] })
private extern class _UnknownUserIdError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "user", instanceName: "user.user", imports: ["os/user"] })
private extern class _UnknownUserIdErrorConv {

    @:pure @:native("UnknownUserIdError") static function of<T>(value: T): _UnknownUserIdError;

}