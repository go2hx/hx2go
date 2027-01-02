package go.net.url;

@:forward
@:go.Type({ name: "EscapeError", instanceName: "url.EscapeError", imports: ["net/url"] })
extern abstract EscapeError(_EscapeError) from _EscapeError to _EscapeError {

    @:from static extern inline function fromBasic(value: String): EscapeError {
        return _EscapeErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "EscapeError", instanceName: "url.EscapeError", imports: ["net/url"] })
private extern class _EscapeError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "url", instanceName: "url.url", imports: ["net/url"] })
private extern class _EscapeErrorConv {

    @:pure @:native("EscapeError") static function of<T>(value: T): _EscapeError;

}