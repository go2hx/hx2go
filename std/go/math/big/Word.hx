package go.math.big;

/**
    A Word represents a single digit of a multi-precision unsigned integer.
**/
@:go.Type({ name: "Word", instanceName: "big.Word", imports: ["math/big"] })
extern typedef Word = go.GoUInt;