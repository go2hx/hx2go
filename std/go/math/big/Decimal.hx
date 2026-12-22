package go.math.big;

@:structInit
@:go.Type({ name: "decimal", instanceName: "big.decimal", imports: ["math/big"] })
extern class Decimal {

    function new();

    @:native("String") function string(): (String);

}