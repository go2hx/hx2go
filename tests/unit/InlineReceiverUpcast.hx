package unit;

private class Base {
    public var parent:Base;
    public function new(?parent:Base) this.parent = parent;
    public function removeChild(child:Base) assert(child != null);
    public inline function remove() {
        if (this != null && parent != null) parent.removeChild(this);
    }
}
private class Child extends Base {}
private class Owner {
    var child:Child;
    public function new() child = new Child(new Base());
    public function clear() {
        if (child != null) {
            child.remove();
            child = null;
        }
    }
}

function main() {
    var child = new Child(new Base());
    child.remove();
    new Owner().clear();
}
