package go.net.rpc;

/**
    ServerError represents an error that has been returned from
    the remote side of the RPC connection.
**/
@:forward
@:go.Type({ name: "ServerError", instanceName: "rpc.ServerError", imports: ["net/rpc"] })
extern abstract ServerError(_ServerError) from _ServerError to _ServerError {

    @:from static extern inline function fromBasic(value: String): ServerError {
        return _ServerErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "ServerError", instanceName: "rpc.ServerError", imports: ["net/rpc"] })
private extern class _ServerError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "rpc", instanceName: "rpc.rpc", imports: ["net/rpc"] })
private extern class _ServerErrorConv {

    @:pure @:native("ServerError") static function of<T>(value: T): _ServerError;

}