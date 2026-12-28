package go.encoding.json.jsontext;

@:structInit
@:go.Type({ name: "ioError", instanceName: "jsontext.ioError", imports: ["encoding/json/jsontext"] })
extern class IoError {

    function new();

    @:native("Error") function error(): (String);
    @:native("Unwrap") function unwrap(): (go.Error);

}