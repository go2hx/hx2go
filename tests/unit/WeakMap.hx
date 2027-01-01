package unit;

import go.Syntax;

private class Key {
    public function new() {}
}

private function fill(m: haxe.ds.WeakMap<{}, Int>): Void {
    for (i in 0...100) m.set(new Key(), i);
}

function main() {
    var m = new haxe.ds.WeakMap<{}, Int>();
    var obj = new Key();
    var anon = { x: 1 };
    m.set(obj, 1);
    m.set(anon, 2);

    fill(m);

    go.Runtime.GC();

    assert(m.size() == 2);
    assert(m.get(obj) == 1);
    assert(m.get(anon) == 2);

    for (k in m.keys()) {
        assert(k == obj || k == anon);
    }

    assert(m.remove(obj));
    assert(!m.exists(obj));
}