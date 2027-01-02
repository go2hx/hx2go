package go.os.user;

/**
    UnknownUserError is returned by [Lookup] when
    a user cannot be found.
**/
@:forward
@:go.Type({ name: "UnknownUserError", instanceName: "user.UnknownUserError", imports: ["os/user"] })
extern abstract UnknownUserError(_UnknownUserError) from _UnknownUserError to _UnknownUserError {

    @:from static extern inline function fromBasic(value: String): UnknownUserError {
        return _UnknownUserErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "UnknownUserError", instanceName: "user.UnknownUserError", imports: ["os/user"] })
private extern class _UnknownUserError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "user", instanceName: "user.user", imports: ["os/user"] })
private extern class _UnknownUserErrorConv {

    @:pure @:native("UnknownUserError") static function of<T>(value: T): _UnknownUserError;

}