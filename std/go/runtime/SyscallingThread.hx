package go.runtime;

@:structInit
@:go.Type({ name: "syscallingThread", instanceName: "runtime.syscallingThread", imports: ["runtime"] })
extern class SyscallingThread {

    function new();

}