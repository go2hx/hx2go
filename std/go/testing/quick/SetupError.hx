package go.testing.quick;

/**
    A SetupError is the result of an error in the way that check is being
    used, independent of the functions being tested.
**/
@:forward
@:go.Type({ name: "SetupError", instanceName: "quick.SetupError", imports: ["testing/quick"] })
extern abstract SetupError(_SetupError) from _SetupError to _SetupError {

    @:from static extern inline function fromBasic(value: String): SetupError {
        return _SetupErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "SetupError", instanceName: "quick.SetupError", imports: ["testing/quick"] })
private extern class _SetupError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "quick", instanceName: "quick.quick", imports: ["testing/quick"] })
private extern class _SetupErrorConv {

    @:pure @:native("SetupError") static function of<T>(value: T): _SetupError;

}