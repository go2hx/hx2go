package go.runtime;

@:structInit
@:go.Type({ name: "heapArena", instanceName: "runtime.heapArena", imports: ["runtime"] })
extern class HeapArena {

    function new();

}