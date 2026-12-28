package go.runtime;

@:structInit
@:go.Type({ name: "timer", instanceName: "runtime.timer", imports: ["runtime"] })
extern class Timer {

    function new();

}