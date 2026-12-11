package unit;

import haxe.Constraints.Constructible;

private class Base<T> {
	public var value:T;
}

@:generic
private class InnerGeneric<T:Constructible<Void->Void>> {
	public var innerValue:T;

	public function new() {
		this.innerValue = new T();
	}
}

@:generic
private class OuterGeneric<T:Constructible<Void->Void>> extends Base<InnerGeneric<T>> {
	public function new() {
		this.value = new InnerGeneric();
	}
}

private class Foo {
	public function new() {}

	public function getValue() {
		return "value";
	}
}

function main() {
	var a = new OuterGeneric<Foo>();
	var b:Base<InnerGeneric<Foo>> = a;
	assert(b.value.innerValue.getValue() == "value");
}
