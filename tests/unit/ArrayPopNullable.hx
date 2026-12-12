package unit;

function main() {
	var a:Array<Null<Int>> = [1, null, 3];
	var x = a.pop();
	assert(x == 3);
	var y:Null<Int> = a.pop();
	assert(y == null);
	var z = a.shift();
	assert(z == 1);
	assert(a.pop() == null);
}
