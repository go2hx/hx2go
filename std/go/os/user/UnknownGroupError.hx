package go.os.user;

/**
    UnknownGroupError is returned by [LookupGroup] when
    a group cannot be found.
**/
@:forward
@:go.Type({ name: "UnknownGroupError", instanceName: "user.UnknownGroupError", imports: ["os/user"] })
extern abstract UnknownGroupError(_UnknownGroupError) from _UnknownGroupError to _UnknownGroupError {

    @:from static extern inline function fromBasic(value: String): UnknownGroupError {
        return _UnknownGroupErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "UnknownGroupError", instanceName: "user.UnknownGroupError", imports: ["os/user"] })
private extern class _UnknownGroupError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "user", instanceName: "user.user", imports: ["os/user"] })
private extern class _UnknownGroupErrorConv {

    @:pure @:native("UnknownGroupError") static function of<T>(value: T): _UnknownGroupError;

}