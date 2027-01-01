package unit;

function negate<T:Float>(v:T):T
	return -v;

function negateDyn(v:Dynamic)
    return -v;

function main() {
    assert(-2.5 == negate(2.5));
    assert(-1 == negateDyn(1));
    assert(-1.2 == negateDyn(1.2));
    assert(-2 == -negateDyn(-2));
}
