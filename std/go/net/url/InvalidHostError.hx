package go.net.url;

@:forward
@:go.Type({ name: "InvalidHostError", instanceName: "url.InvalidHostError", imports: ["net/url"] })
extern abstract InvalidHostError(_InvalidHostError) from _InvalidHostError to _InvalidHostError {

    @:from static extern inline function fromBasic(value: String): InvalidHostError {
        return _InvalidHostErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "InvalidHostError", instanceName: "url.InvalidHostError", imports: ["net/url"] })
private extern class _InvalidHostError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "url", instanceName: "url.url", imports: ["net/url"] })
private extern class _InvalidHostErrorConv {

    @:pure @:native("InvalidHostError") static function of<T>(value: T): _InvalidHostError;

}