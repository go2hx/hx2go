package unit;

import haxe.ds.Option;

private class Parent {
    public function new() {}
}

private class Child extends Parent {}

function main() {
    var child = new Child();
    var option:Option<Parent> = Some(child);

    switch option {
        case Some(parent): assert(parent == child);
        case None: assert(false);
    }
}
