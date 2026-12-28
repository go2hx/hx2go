package unit;

function main() {
    assert(([1, 2, 3] : Dynamic) != ([1, 2, 3] : Dynamic));
    assert(([1, 2, 3] : Dynamic) != [1, 2, 3]);

    var a = [1];
    var intDynamicArray: Dynamic = a;
    var anyArray: Array<Dynamic> = intDynamicArray;
    var floatArray: Array<Float> = intDynamicArray;
    var anyDynamicArray: Dynamic = anyArray;
    var floatDynamicArray: Dynamic = floatArray;

    assert(intDynamicArray == a);
    assert(intDynamicArray == anyArray);
    assert(intDynamicArray == floatDynamicArray);
    assert(anyDynamicArray   == floatDynamicArray);
}
