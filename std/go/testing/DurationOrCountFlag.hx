package go.testing;

@:structInit
@:go.Type({ name: "durationOrCountFlag", instanceName: "testing.durationOrCountFlag", imports: ["testing"] })
extern class DurationOrCountFlag {

    function new();

    @:native("Set") function set(s: String): (go.Error);
    @:native("String") function string(): (String);

}