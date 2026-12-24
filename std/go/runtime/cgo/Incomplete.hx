package go.runtime.cgo;

/**
    Incomplete is used specifically for the semantics of incomplete C types.
**/
@:structInit
@:go.Type({ name: "Incomplete", instanceName: "cgo.Incomplete", imports: ["runtime/cgo"] })
extern class Incomplete {

    function new();

}