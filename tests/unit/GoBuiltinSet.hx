package unit;

import go.GoArray;
import go.Map as GoMap;
import go.Slice;
import go.Syntax;

function main() {
    var flag = true;

    // go.Slice set
    var s = new Slice<Int>(3);
    s[0] = 10;
    var sv = (s[1] = 20);
    s[2] = flag ? 30 : 0;
    assert(sv == 20);
    assert(s[0] == 10);
    assert(s[1] == 20);
    assert(s[2] == 30);

    // go.Map set
    var m = new GoMap<String, Int>();
    m["a"] = 1;
    m[flag ? "b" : "c"] = flag ? 2 : 99;
    m["a"] = 10;
    assert(m["a"] == 10);
    assert(m["b"] == 2);
    assert(m.size() == 2);

    // go.GoArray set
    var a: GoArray<Int, 3> = Syntax.code("[3]int32{}");
    a[0] = 100;
    var av = (a[1] = 200);
    a[2] = flag ? 300 : 0;
    assert(av == 200);
    assert(a[0] == 100);
    assert(a[1] == 200);
    assert(a[2] == 300);
}
