package go.net;

@:forward
@:go.Type({ name: "UnknownNetworkError", instanceName: "net.UnknownNetworkError", imports: ["net"] })
extern abstract UnknownNetworkError(_UnknownNetworkError) from _UnknownNetworkError to _UnknownNetworkError {

    @:from static extern inline function fromBasic(value: String): UnknownNetworkError {
        return _UnknownNetworkErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "UnknownNetworkError", instanceName: "net.UnknownNetworkError", imports: ["net"] })
private extern class _UnknownNetworkError {

    @:native("Error") function error(): (String);
    @:native("Temporary") function temporary(): (Bool);
    @:native("Timeout") function timeout(): (Bool);

}

@:go.Type({ name: "net", instanceName: "net.net", imports: ["net"] })
private extern class _UnknownNetworkErrorConv {

    @:pure @:native("UnknownNetworkError") static function of<T>(value: T): _UnknownNetworkError;

}