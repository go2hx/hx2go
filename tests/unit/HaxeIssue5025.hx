package unit;

private enum SomeEnum {
	Value(i:Int);
}

// haxe optimises the null access away on every target.
@:analyzer(no_optimize)
function main() {
	var reached = false;
	try {
		switch ((null : SomeEnum)) {
			case Value(i):
				reached = true;
		}
	} catch (e:Dynamic) {}
	assert(!reached);
}
