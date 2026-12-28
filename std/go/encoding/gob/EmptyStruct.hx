package go.encoding.gob;

@:structInit
@:go.Type({ name: "emptyStruct", instanceName: "gob.emptyStruct", imports: ["encoding/gob"] })
extern class EmptyStruct {

    function new();

}