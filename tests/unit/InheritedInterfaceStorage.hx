package unit;

private interface Enabled {
    public var enabled:Bool;
}
private class Parent {
    public var enabled = true;
    public function new() {}
}
private class Child extends Parent implements Enabled {}

function main() {
    var c = new Child();
    var p:Parent = c;
    assert(c.enabled);
    c.enabled = false;
    assert(!p.enabled);
    p.enabled = true;
    assert(c.enabled);
}
