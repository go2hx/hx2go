package haxe.ds;

import go.Byte;
import go.Pointer;
import go.Syntax;
import go.reflect.Kind;
import go.reflect.Value;

private typedef Ref = go.weak.Pointer<Byte>;

private class WeakEntry<V> {

    public var type: go.reflect.Type;
    public var value: V;

    public function new(type: go.reflect.Type, value: V) {
        this.type = type;
        this.value = value;
    }

}

class WeakMap<K: {}, V> implements haxe.Constraints.IMap<K, V> {

    private var h: go.Map<Ref, WeakEntry<V>>;
    private var sweepAt: Int = 32;

    public function new(): Void {
        h = new go.Map<Ref, WeakEntry<V>>();
    }

    private function ref(value: Value): Ref {
        var kind: Kind = value.kind();
        if (kind != go.Reflect.ptr && kind != go.Reflect.map) {
            throw 'WeakMap key must be an object';
        }

        var ptr = value.unsafePointer();
        var bytes: Pointer<Byte> = cast ptr;

        return go.Weak.make(bytes);
    }

    private function keyOf(ref: Ref, entry: WeakEntry<V>): Null<K> {
        var ptr = ref.value();
        if (ptr == null) {
            return null;
        }

        var slot: go.unsafe.Pointer = cast Pointer.addressOf(ptr);
        var key: Dynamic = go.Reflect.newAt(entry.type, slot).elem()._interface();

        return key;
    }

    private function sweep(): Void {
        for (ref in h.keys().toArray()) {
            if (ref.value() == null) {
                h.remove(ref);
            }
        }
    }

    public function set(key: K, value: V): Void {
        var v = go.Reflect.valueOf(key);
        h.set(ref(v), new WeakEntry(v.type(), value));

        if ((h.size() : Int) >= sweepAt) {
            sweep();
            sweepAt = (h.size() : Int) * 2 + 32;
        }
    }

    public function get(key: K): Null<V> {
        return h.get(ref(go.Reflect.valueOf(key)))?.value;
    }

    public function exists(key: K): Bool {
        return h.exists(ref(go.Reflect.valueOf(key)));
    }

    public function remove(key: K): Bool {
        var r = ref(go.Reflect.valueOf(key));
        if (!h.exists(r)) {
            return false;
        }

        h.remove(r);
        return true;
    }

    public function keys(): Iterator<K> {
        var out: Array<K> = [];
        for (ref in h.keys().toArray()) {
            var key = keyOf(ref, h.get(ref));
            if (key == null) h.remove(ref);
            else out.push(key);
        }

        return out.iterator();
    }

    public function iterator(): Iterator<V> {
        sweep();
        return [for (e in h.values().toArray()) e.value].iterator();
    }

    @:runtime public inline function keyValueIterator(): KeyValueIterator<K, V> {
        return new haxe.iterators.MapKeyValueIterator(this);
    }

    public function copy(): WeakMap<K, V> {
        var copied = new WeakMap<K, V>();
        for (key in keys()) copied.set(key, get(key));
        return copied;
    }

    public function toString(): String {
        return "[" + [for (key in keys()) '${Std.string(key)} => ${Std.string(get(key))}'].join(", ") + "]";
    }

    public function clear(): Void {
        h.clear();
    }

    public function size(): Int {
        sweep();
        return h.size();
    }

}