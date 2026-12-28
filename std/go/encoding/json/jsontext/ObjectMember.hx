package go.encoding.json.jsontext;

@:structInit
@:go.Type({ name: "objectMember", instanceName: "jsontext.objectMember", imports: ["encoding/json/jsontext"] })
extern class ObjectMember {

    function new();

    @:native("Compare") function compare(y: go.encoding.json.jsontext.ObjectMember): (go.GoInt);

}