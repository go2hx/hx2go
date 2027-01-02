package go.os.user;

/**
    UnknownGroupIdError is returned by [LookupGroupId] when
    a group cannot be found.
**/
@:forward
@:go.Type({ name: "UnknownGroupIdError", instanceName: "user.UnknownGroupIdError", imports: ["os/user"] })
extern abstract UnknownGroupIdError(_UnknownGroupIdError) from _UnknownGroupIdError to _UnknownGroupIdError {

    @:from static extern inline function fromBasic(value: String): UnknownGroupIdError {
        return _UnknownGroupIdErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "UnknownGroupIdError", instanceName: "user.UnknownGroupIdError", imports: ["os/user"] })
private extern class _UnknownGroupIdError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "user", instanceName: "user.user", imports: ["os/user"] })
private extern class _UnknownGroupIdErrorConv {

    @:pure @:native("UnknownGroupIdError") static function of<T>(value: T): _UnknownGroupIdError;

}