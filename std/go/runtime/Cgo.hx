package go.runtime;

/**
    Package cgo contains runtime support for code generated
    by the cgo tool.  See the documentation for the cgo command
    for details on using cgo.
**/
@:go.Type({ name: "cgo", instanceName: "cgo.cgo", imports: ["runtime/cgo"] })
extern class Cgo {

    /**
        NewHandle returns a handle for a given value.
        
        The handle is valid until the program calls Delete on it. The handle
        uses resources, and this package assumes that C code may hold on to
        the handle, so a program must explicitly call Delete when the handle
        is no longer needed.
        
        The intended use is to pass the returned handle to C code, which
        passes it back to Go, which calls Value.
    **/
    @:native("NewHandle") static function newHandle(v: Dynamic): (go.runtime.cgo.Handle);

}