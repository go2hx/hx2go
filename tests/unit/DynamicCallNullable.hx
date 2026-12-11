package unit;

private function opt(b:Null<Bool>):Null<Bool> {
    return b;
}

function main() {
    var fn:Dynamic = opt;

    var t:Null<Bool> = fn(true);
    assert(t == true);

    var n:Null<Bool> = fn(null);
    assert(n == null);
}
