package go.debug.gosym;

/**
    UnknownFileError represents a failure to find the specific file in
    the symbol table.
**/
@:forward
@:go.Type({ name: "UnknownFileError", instanceName: "gosym.UnknownFileError", imports: ["debug/gosym"] })
extern abstract UnknownFileError(_UnknownFileError) from _UnknownFileError to _UnknownFileError {

    @:from static extern inline function fromBasic(value: String): UnknownFileError {
        return _UnknownFileErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "UnknownFileError", instanceName: "gosym.UnknownFileError", imports: ["debug/gosym"] })
private extern class _UnknownFileError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "gosym", instanceName: "gosym.gosym", imports: ["debug/gosym"] })
private extern class _UnknownFileErrorConv {

    @:pure @:native("UnknownFileError") static function of<T>(value: T): _UnknownFileError;

}