package go.image.jpeg;

/**
    An UnsupportedError reports that the input uses a valid but unimplemented JPEG feature.
**/
@:forward
@:go.Type({ name: "UnsupportedError", instanceName: "jpeg.UnsupportedError", imports: ["image/jpeg"] })
extern abstract UnsupportedError(_UnsupportedError) from _UnsupportedError to _UnsupportedError {

    @:from static extern inline function fromBasic(value: String): UnsupportedError {
        return _UnsupportedErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "UnsupportedError", instanceName: "jpeg.UnsupportedError", imports: ["image/jpeg"] })
private extern class _UnsupportedError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "jpeg", instanceName: "jpeg.jpeg", imports: ["image/jpeg"] })
private extern class _UnsupportedErrorConv {

    @:pure @:native("UnsupportedError") static function of<T>(value: T): _UnsupportedError;

}