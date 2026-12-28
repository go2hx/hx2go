package go.errors;

@:structInit
@:go.Type({ name: "errorString", instanceName: "errors.errorString", imports: ["errors"] })
extern class ErrorString {

    function new();

    @:native("Error") function error(): (String);

}