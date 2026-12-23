package unit;

private class Foo {
    public function new() {}
}

private typedef MyInt = Int;

private function throws(f:Void->Dynamic):Bool {
    return try {
        f();
        false;
    } catch (_:Dynamic) true;
}

function main() {
    var string:Dynamic = "foo";
    var int:Dynamic = 5;
    var float:Dynamic = 2.5;
    var bool:Dynamic = true;
    var foo:Dynamic = new Foo();
    var nothing:Dynamic = null;

    // valid casts
    assert(cast(int, Int) == 5);
    assert(cast(int, Float) == 5.0);
    assert(cast(string, String) == "foo");
    assert(cast(nothing, String) == null);

    assert(throws(() -> cast(string, Int)));
    assert(throws(() -> cast(string, Float)));
    assert(throws(() -> cast(string, Bool)));
    assert(throws(() -> cast(float, Int)));
    assert(throws(() -> cast(bool, Int)));


    assert(throws(() -> cast(int, String)));
    assert(throws(() -> cast(bool, String)));
    assert(throws(() -> cast(foo, String)));

    var nullable:Null<Float> = 2.5;
    assert(throws(() -> cast(nullable, Int)));
    assert(throws(() -> cast(string, MyInt)));

    #if go
    // go.GoInt and other Go number types
    var goInt:go.GoInt = 7;
    var goInt64:go.Int64 = 7;
    var goUInt8:go.UInt8 = 7;
    var dynGoInt:Dynamic = goInt;
    var dynInt64:Dynamic = goInt64;
    var dynUInt8:Dynamic = goUInt8;
    assert(!throws(() -> cast(dynGoInt, Int)));
    assert(!throws(() -> cast(dynInt64, Int)));
    assert(!throws(() -> cast(dynUInt8, Int)));
    #end
    
    assert(throws(() -> cast(new Foo(), Int)));
}
