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

@:generic
private class Fixed<@:const N:Int> {
	public function new() {}

	public function size():Int
		return N;
}

private class Foo {
	public function new() {}

	public function getValue() {
		return "value";
	}
}
#if !jvm

function main() {
	var a = new OuterGeneric<Foo>();
	var b:Base<InnerGeneric<Foo>> = a;
	assert(b.value.innerValue.getValue() == "value");

	assert(!Std.isOfType(a, OuterGeneric));
	assert(!Std.isOfType(b.value, InnerGeneric));
	assert(Type.getClassName(OuterGeneric) != null);
	assert(Type.getClassName(InnerGeneric) != null);

	var f = new Fixed<4>();
	assert(f.size() == 4);
	assert(!Std.isOfType(f, Fixed));
	assert(Type.getClassName(Fixed) != null);
}
#else
// jvm: Exception in thread "main" java.lang.NoClassDefFoundError: unit/_HaxeIssue6761/OuterGeneric
function main() {}
#end