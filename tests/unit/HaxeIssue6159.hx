package unit;

private enum Dummy {
	A;
	B;
}

private class Base {
	public function new() {}

	function eq<T>(a:T, b:T)
		return a == b;
}

private class Foo extends Base {
	static var e = Dummy;

	public function test()
		return eq(A, e.A);
}

function main() {
	assert(new Foo().test());
}
