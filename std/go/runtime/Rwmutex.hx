package go.runtime;

@:structInit
@:go.Type({ name: "rwmutex", instanceName: "runtime.rwmutex", imports: ["runtime"] })
extern class Rwmutex {

    function new();

}