package unit;

private class Box {
    static var cache = new Map<{}, Int>();
    public var x:Null<Int>;
    public function new(x:Int) {
        this.x = x;
        cache.set(Box, x);
    }
    public function value() return cache.get(Box);
}

function main() {
    var b = Type.createInstance(Box, [7]);
    assert(b.x == 7);
    assert(b.value() == 7);
    var empty = Type.createEmptyInstance(Box);
    assert(empty.x == null);
}
