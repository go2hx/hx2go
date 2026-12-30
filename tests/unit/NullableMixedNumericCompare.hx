package unit;

private function cmp(a:Null<Int>, b:Float, expected:Array<Bool>) {
    assert((a < b) == expected[0]);
    assert((b > a) == expected[0]);
    assert((a >= b) == expected[1]);
    assert((b <= a) == expected[1]);
}

function main() {
    cmp(4, 4.5, [true, false]);
    cmp(5, 4.5, [false, true]);
    cmp(null, 4.5, [false, false]);
    var values:Array<Null<Int>> = [4];
    var n = values[0];
    assert(!(n > Math.pow(2, 32) - 1));
}
