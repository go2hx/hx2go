package go.runtime;

@:structInit
@:go.Type({ name: "stack", instanceName: "runtime.stack", imports: ["runtime"] })
extern class Stack {

    function new();

}