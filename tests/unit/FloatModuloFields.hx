package unit;

private class Box {
    public var x:Float = 5.5;
    public var life:Float = 2.0;
    public var time:Float = 0.5;
    public function new() {}
    public function mod(y:Float):Float {
        x %= y;
        return x;
    }
    public function value(t:Float):Float return (t + this.time) % this.life;
}

function main() {
    assert(new Box().mod(2.0) == 1.5);
    assert(new Box().value(3.0) == 1.5);
    var box = new Box();
    var calls = 0;
    function next():Box { calls++; return box; }
    next().x %= 2.0;
    assert(box.x == 1.5);
    assert(calls == 1);
    var values = [5.5];
    var arrayCalls = 0;
    var indexCalls = 0;
    function array():Array<Float> { arrayCalls++; return values; }
    function index():Int { indexCalls++; return 0; }
    array()[index()] %= 2.0;
    assert(values[0] == 1.5);
    assert(arrayCalls == 1);
    assert(indexCalls == 1);
    #if go
    var single:Single = 5.5;
    single %= 2.0;
    var expected:Single = 1.5;
    assert(single == expected);
    #end
}
