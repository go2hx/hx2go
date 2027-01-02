package go.flag;

@:forward
@:go.Type({ name: "boolValue", instanceName: "flag.boolValue", imports: ["flag"] })
extern abstract BoolValue(_BoolValue) from _BoolValue to _BoolValue {

    @:from static extern inline function fromBasic(value: Bool): BoolValue {
        return _BoolValueConv.of(value);
    }

    @:to extern inline function toBasic(): Bool {
        return go.Syntax.code("bool({0})", this);
    }

}

@:go.Type({ name: "boolValue", instanceName: "flag.boolValue", imports: ["flag"] })
private extern class _BoolValue {

    @:native("Get") function get(): (Dynamic);
    @:native("IsBoolFlag") function isBoolFlag(): (Bool);
    @:native("Set") function set(s: String): (go.Error);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "flag", instanceName: "flag.flag", imports: ["flag"] })
private extern class _BoolValueConv {

    @:pure @:native("boolValue") static function of<T>(value: T): _BoolValue;

}