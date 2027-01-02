package go.encoding.asn1;

@:forward
@:go.Type({ name: "stringEncoder", instanceName: "asn1.stringEncoder", imports: ["encoding/asn1"] })
extern abstract StringEncoder(_StringEncoder) from _StringEncoder to _StringEncoder {

    @:from static extern inline function fromBasic(value: String): StringEncoder {
        return _StringEncoderConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "stringEncoder", instanceName: "asn1.stringEncoder", imports: ["encoding/asn1"] })
private extern class _StringEncoder {

    @:native("Encode") function encode(dst: go.Slice<go.Byte>): Void;
    @:native("Len") function len(): (go.GoInt);

}

@:go.Type({ name: "asn1", instanceName: "asn1.asn1", imports: ["encoding/asn1"] })
private extern class _StringEncoderConv {

    @:pure @:native("stringEncoder") static function of<T>(value: T): _StringEncoder;

}