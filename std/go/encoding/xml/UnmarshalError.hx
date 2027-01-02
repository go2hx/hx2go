package go.encoding.xml;

/**
    An UnmarshalError represents an error in the unmarshaling process.
**/
@:forward
@:go.Type({ name: "UnmarshalError", instanceName: "xml.UnmarshalError", imports: ["encoding/xml"] })
extern abstract UnmarshalError(_UnmarshalError) from _UnmarshalError to _UnmarshalError {

    @:from static extern inline function fromBasic(value: String): UnmarshalError {
        return _UnmarshalErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "UnmarshalError", instanceName: "xml.UnmarshalError", imports: ["encoding/xml"] })
private extern class _UnmarshalError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "xml", instanceName: "xml.xml", imports: ["encoding/xml"] })
private extern class _UnmarshalErrorConv {

    @:pure @:native("UnmarshalError") static function of<T>(value: T): _UnmarshalError;

}