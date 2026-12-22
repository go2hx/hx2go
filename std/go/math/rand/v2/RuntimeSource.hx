package go.math.rand.v2;

@:structInit
@:go.Type({ name: "runtimeSource", instanceName: "rand.runtimeSource", imports: ["math/rand/v2"] })
extern class RuntimeSource {

    function new();

    @:native("Uint64") function uint64(): (go.UInt64);

}