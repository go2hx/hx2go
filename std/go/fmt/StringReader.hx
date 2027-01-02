package go.fmt;

@:forward
@:go.Type({ name: "stringReader", instanceName: "fmt.stringReader", imports: ["fmt"] })
extern abstract StringReader(_StringReader) from _StringReader to _StringReader {

    @:from static extern inline function fromBasic(value: String): StringReader {
        return _StringReaderConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "stringReader", instanceName: "fmt.stringReader", imports: ["fmt"] })
private extern class _StringReader {

    @:native("Read") function read(b: go.Slice<go.Byte>): (go.Result<go.GoInt>);

}

@:go.Type({ name: "fmt", instanceName: "fmt.fmt", imports: ["fmt"] })
private extern class _StringReaderConv {

    @:pure @:native("stringReader") static function of<T>(value: T): _StringReader;

}