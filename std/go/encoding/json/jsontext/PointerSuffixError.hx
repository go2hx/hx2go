package go.encoding.json.jsontext;

@:structInit
@:go.Type({ name: "pointerSuffixError", instanceName: "jsontext.pointerSuffixError", imports: ["encoding/json/jsontext"] })
extern class PointerSuffixError {

    function new();

    @:native("Error") function error(): (String);

}