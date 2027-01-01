package unit;

private class Base {
    public function new() {}
    public function get(ok:Bool):Base return this;
}
private class Child extends Base {
    override public function get(ok:Bool) {
        if (!ok) return null;
        return new Child();
    }
}

function main() {
    var child = new Child();
    assert(child.get(false) == null);
    assert(child.get(true) != null);
}
