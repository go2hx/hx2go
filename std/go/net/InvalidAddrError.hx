package go.net;

@:forward
@:go.Type({ name: "InvalidAddrError", instanceName: "net.InvalidAddrError", imports: ["net"] })
extern abstract InvalidAddrError(_InvalidAddrError) from _InvalidAddrError to _InvalidAddrError {

    @:from static extern inline function fromBasic(value: String): InvalidAddrError {
        return _InvalidAddrErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "InvalidAddrError", instanceName: "net.InvalidAddrError", imports: ["net"] })
private extern class _InvalidAddrError {

    @:native("Error") function error(): (String);
    @:native("Temporary") function temporary(): (Bool);
    @:native("Timeout") function timeout(): (Bool);

}

@:go.Type({ name: "net", instanceName: "net.net", imports: ["net"] })
private extern class _InvalidAddrErrorConv {

    @:pure @:native("InvalidAddrError") static function of<T>(value: T): _InvalidAddrError;

}