package go.runtime;

@:structInit
@:go.Type({ name: "finalizer", instanceName: "runtime.finalizer", imports: ["runtime"] })
extern class Finalizer {

    function new();

}