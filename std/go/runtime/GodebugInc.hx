package go.runtime;

@:structInit
@:go.Type({ name: "godebugInc", instanceName: "runtime.godebugInc", imports: ["runtime"] })
extern class GodebugInc {

    function new();

    @:native("IncNonDefault") function incNonDefault(): Void;

}