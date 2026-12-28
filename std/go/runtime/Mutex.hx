package go.runtime;

@:structInit
@:go.Type({ name: "mutex", instanceName: "runtime.mutex", imports: ["runtime"] })
extern class Mutex {

    function new();

}