package go.runtime;

@:structInit
@:go.Type({ name: "ucontext", instanceName: "runtime.ucontext", imports: ["runtime"] })
extern class Ucontext {

    function new();

}