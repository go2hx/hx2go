package unit;

private class Base { public function new() {} }
private class Child extends Base {}
private typedef ChildAlias = Child;

function main() {
    var child:ChildAlias = new Child();
    var base:Base = child;
    assert(child == base);
    assert(child != new Base());
}
