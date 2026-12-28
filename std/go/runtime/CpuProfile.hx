package go.runtime;

@:structInit
@:go.Type({ name: "cpuProfile", instanceName: "runtime.cpuProfile", imports: ["runtime"] })
extern class CpuProfile {

    function new();

}