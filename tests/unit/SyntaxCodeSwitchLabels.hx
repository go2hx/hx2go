package unit;

import go.Syntax;

function classify(x:Int):String {
    var s = "";
    untyped __go__("switch {0} {", x);
    untyped __go__("case 1, 2:");
        s = "low";
    untyped __go__("case 3:");
        s = "three";
    untyped __go__("default:");
        s = "other";
    untyped __go__("}");
    return s;
}

function main() {
    assert(classify(1) == "low");
    assert(classify(2) == "low");
    assert(classify(3) == "three");
    assert(classify(9) == "other");
}
