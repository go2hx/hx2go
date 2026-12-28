package go.net.http;

@:structInit
@:go.Type({ name: "unsupportedTEError", instanceName: "http.unsupportedTEError", imports: ["net/http"] })
extern class UnsupportedTEError {

    function new();

    @:native("Error") function error(): (String);

}