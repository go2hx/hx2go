package unit;

private function value(prop:Dynamic, idx:Int):Null<Float> {
    return prop != null ? (prop[idx] : Float) : null;
}

function main() {
    assert(value([1.5, 2.5], 1) == 2.5);
    assert(value(null, 0) == null);
}
