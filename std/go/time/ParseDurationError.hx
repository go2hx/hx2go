package go.time;

@:structInit
@:go.Type({ name: "parseDurationError", instanceName: "time.parseDurationError", imports: ["time"] })
extern class ParseDurationError {

    function new();

    @:native("Error") function error(): (String);

}