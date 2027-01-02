package go.compress.flate;

/**
    An InternalError reports an error in the flate code itself.
**/
@:forward
@:go.Type({ name: "InternalError", instanceName: "flate.InternalError", imports: ["compress/flate"] })
extern abstract InternalError(_InternalError) from _InternalError to _InternalError {

    @:from static extern inline function fromBasic(value: String): InternalError {
        return _InternalErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "InternalError", instanceName: "flate.InternalError", imports: ["compress/flate"] })
private extern class _InternalError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "flate", instanceName: "flate.flate", imports: ["compress/flate"] })
private extern class _InternalErrorConv {

    @:pure @:native("InternalError") static function of<T>(value: T): _InternalError;

}