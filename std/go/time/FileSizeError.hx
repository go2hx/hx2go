package go.time;

@:forward
@:go.Type({ name: "fileSizeError", instanceName: "time.fileSizeError", imports: ["time"] })
extern abstract FileSizeError(_FileSizeError) from _FileSizeError to _FileSizeError {

    @:from static extern inline function fromBasic(value: String): FileSizeError {
        return _FileSizeErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "fileSizeError", instanceName: "time.fileSizeError", imports: ["time"] })
private extern class _FileSizeError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "time", instanceName: "time.time", imports: ["time"] })
private extern class _FileSizeErrorConv {

    @:pure @:native("fileSizeError") static function of<T>(value: T): _FileSizeError;

}