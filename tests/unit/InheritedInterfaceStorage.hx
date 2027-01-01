package unit;

private interface Enabled {
    public var enabled:Bool;
}
private class Parent {
    public var enabled = true;
    public function new() {}
}
private class Child extends Parent implements Enabled {}
private interface AlsoEnabled {
    public var enabled:Bool;
}
private class Grandchild extends Child implements AlsoEnabled {}

function main() {
    var c = new Child();
    var p:Parent = c;
    assert(c.enabled);
    c.enabled = false;
    assert(!p.enabled);
    p.enabled = true;
    assert(c.enabled);

    var g = new Grandchild();
    var middle:Child = g;
    var root:Parent = g;
    assert(g.enabled);
    g.enabled = false;
    assert(!middle.enabled && !root.enabled);
    middle.enabled = true;
    assert(g.enabled && root.enabled);
    root.enabled = false;
    assert(!g.enabled);
}
