package unit;

private class Box<T> {
    public function new() {}
    function merge(a:T, b:T):T return b;
    public dynamic function load(parent:T, obj:T):T return merge(parent, obj);
}

private class Base {
    public var x:Int = 2;
    public function new() {}
    public dynamic function calc() {
        var f = () -> x;
        return f();
    }
    public dynamic function optional(?id:Int):String return id == null ? "empty" : Std.string(id);
    public function draw() return calc();
}

private class Child extends Base {
    override public function draw() return super.draw();
}

function main() {
    assert(new Box<Int>().load(1, 2) == 2);
    var c = new Child();
    assert(c.draw() == 2);
    assert(c.optional() == "empty");
    assert(c.optional(7) == "7");
    c.x = 3;
    assert(c.draw() == 3);
    c.calc = () -> 8;
    assert(c.draw() == 8);
}
