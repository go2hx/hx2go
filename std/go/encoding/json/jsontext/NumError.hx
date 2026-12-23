package go.encoding.json.jsontext;

@:structInit
@:go.Type({ name: "numError", instanceName: "jsontext.numError", imports: ["encoding/json/jsontext"] })
extern class NumError {

    function new();

    @:native("Error") function error(): (String);
    @:native("Unwrap") function unwrap(): (go.Error);

}