package go.go.constant;

@:forward
@:go.Type({ name: "boolVal", instanceName: "constant.boolVal", imports: ["go/constant"] })
extern abstract BoolVal(_BoolVal) from _BoolVal to _BoolVal {

    @:from static extern inline function fromBasic(value: Bool): BoolVal {
        return _BoolValConv.of(value);
    }

    @:to extern inline function toBasic(): Bool {
        return go.Syntax.code("bool({0})", this);
    }

}

@:go.Type({ name: "boolVal", instanceName: "constant.boolVal", imports: ["go/constant"] })
private extern class _BoolVal {

    @:native("ExactString") function exactString(): (String);
    @:native("Kind") function kind(): (go.go.constant.Kind);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "constant", instanceName: "constant.constant", imports: ["go/constant"] })
private extern class _BoolValConv {

    @:pure @:native("boolVal") static function of<T>(value: T): _BoolVal;

}