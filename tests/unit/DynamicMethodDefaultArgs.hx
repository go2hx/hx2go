package unit;

// Reduced from haxe unit test (hxcpp) Issue189
class DynDefaultArgsBox {
	public function new() {}

	public dynamic function dynamicWidthDefaults(first = true, second = 6, third = 10.5):Float {
		return first ? second : third;
	}
}

function main() {
	var b = new DynDefaultArgsBox();
	assert(b.dynamicWidthDefaults() == 6);
	assert(b.dynamicWidthDefaults(false) == 10.5);
	assert(b.dynamicWidthDefaults(true, 42) == 42);
	assert(b.dynamicWidthDefaults(false, 42, 3.5) == 3.5);

	b.dynamicWidthDefaults = function(first = true, second = 6, third = 10.5):Float {
		return first ? third : second;
	};
	assert(b.dynamicWidthDefaults() == 10.5);
	assert(b.dynamicWidthDefaults(false) == 6);
}
