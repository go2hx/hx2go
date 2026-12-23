package go.encoding.gob;

@:structInit
@:go.Type({ name: "gobError", instanceName: "gob.gobError", imports: ["encoding/gob"] })
extern class GobError {

    function new();

}