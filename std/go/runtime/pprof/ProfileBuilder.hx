package go.runtime.pprof;

@:structInit
@:go.Type({ name: "profileBuilder", instanceName: "pprof.profileBuilder", imports: ["runtime/pprof"] })
extern class ProfileBuilder {

    function new();

}