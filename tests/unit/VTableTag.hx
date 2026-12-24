package unit;
import go.Reflect;
import go.Syntax;

function main() {
    var field = Reflect.typeOf(new Foo()).elem().field(0);
    var tag: String = Syntax.code("{0}.Get({1})", field.tag, "admin");
    assert(tag == "view:exclude");
}

@:go.VTableTag('admin:"view:exclude"')
private class Foo {
    public function new() {}
}
