package go.runtime;

@:structInit
@:go.Type({ name: "notInHeap", instanceName: "runtime.notInHeap", imports: ["runtime"] })
extern class NotInHeap {

    function new();

}