package go.flag;

@:forward
@:go.Type({ name: "stringValue", instanceName: "flag.stringValue", imports: ["flag"] })
extern abstract StringValue(_StringValue) from _StringValue to _StringValue {

    @:from static extern inline function fromBasic(value: String): StringValue {
        return _StringValueConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "stringValue", instanceName: "flag.stringValue", imports: ["flag"] })
private extern class _StringValue {

    @:native("Get") function get(): (Dynamic);
    @:native("Set") function set(val: String): (go.Error);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "flag", instanceName: "flag.flag", imports: ["flag"] })
private extern class _StringValueConv {

    @:pure @:native("stringValue") static function of<T>(value: T): _StringValue;

}