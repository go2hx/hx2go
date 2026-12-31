package unit;

private typedef MaybeInt = Null<Int>;

private function next(x:MaybeInt):MaybeInt return x == null ? null : x + 1;

function main() {
    assert(next(4) == 5);
    assert(next(null) == null);
}
