package go.image.png;

/**
    A FormatError reports that the input is not a valid PNG.
**/
@:forward
@:go.Type({ name: "FormatError", instanceName: "png.FormatError", imports: ["image/png"] })
extern abstract FormatError(_FormatError) from _FormatError to _FormatError {

    @:from static extern inline function fromBasic(value: String): FormatError {
        return _FormatErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "FormatError", instanceName: "png.FormatError", imports: ["image/png"] })
private extern class _FormatError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "png", instanceName: "png.png", imports: ["image/png"] })
private extern class _FormatErrorConv {

    @:pure @:native("FormatError") static function of<T>(value: T): _FormatError;

}