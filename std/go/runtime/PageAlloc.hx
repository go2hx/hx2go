package go.runtime;

@:structInit
@:go.Type({ name: "pageAlloc", instanceName: "runtime.pageAlloc", imports: ["runtime"] })
extern class PageAlloc {

    function new();

}