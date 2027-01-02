package go.encoding.json;

/**
    A Number represents a JSON number literal.
**/
@:forward
@:go.Type({ name: "Number", instanceName: "json.Number", imports: ["encoding/json"] })
extern abstract Number(_Number) from _Number to _Number {

    @:from static extern inline function fromBasic(value: String): Number {
        return _NumberConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "Number", instanceName: "json.Number", imports: ["encoding/json"] })
private extern class _Number {

    /**
        Float64 returns the number as a float64.
    **/
    @:native("Float64") function float64(): (go.Result<Float>);
    /**
        Int64 returns the number as an int64.
    **/
    @:native("Int64") function int64(): (go.Result<go.Int64>);
    /**
        MarshalJSONTo implements [jsonv2.MarshalerTo].
    **/
    @:native("MarshalJSONTo") function marshalJSONTo(enc: go.Pointer<go.encoding.json.jsontext.Encoder>): (go.Error);
    /**
        String returns the literal text of the number.
    **/
    @:native("String") function string(): (String);
    /**
        UnmarshalJSONFrom implements [jsonv2.UnmarshalerFrom].
    **/
    @:native("UnmarshalJSONFrom") function unmarshalJSONFrom(dec: go.Pointer<go.encoding.json.jsontext.Decoder>): (go.Error);

}

@:go.Type({ name: "json", instanceName: "json.json", imports: ["encoding/json"] })
private extern class _NumberConv {

    @:pure @:native("Number") static function of<T>(value: T): _Number;

}