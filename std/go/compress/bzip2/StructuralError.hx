package go.compress.bzip2;

/**
    A StructuralError is returned when the bzip2 data is found to be
    syntactically invalid.
**/
@:forward
@:go.Type({ name: "StructuralError", instanceName: "bzip2.StructuralError", imports: ["compress/bzip2"] })
extern abstract StructuralError(_StructuralError) from _StructuralError to _StructuralError {

    @:from static extern inline function fromBasic(value: String): StructuralError {
        return _StructuralErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "StructuralError", instanceName: "bzip2.StructuralError", imports: ["compress/bzip2"] })
private extern class _StructuralError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "bzip2", instanceName: "bzip2.bzip2", imports: ["compress/bzip2"] })
private extern class _StructuralErrorConv {

    @:pure @:native("StructuralError") static function of<T>(value: T): _StructuralError;

}