package go;

import haxe.iterators.ArrayIterator;

private class GoMapKeyValueIterator<K, V> {

    var keys: Iterator<K>;
    var getFunc: K -> V;

    public inline function new(keys: Iterator<K>, getFunc: K -> V) {
        this.keys = keys;
        this.getFunc = getFunc;
    }

    public inline function hasNext():Bool {
        return keys.hasNext();
    }

    public inline function next():{key:K, value:V} {
        var key = keys.next();
        return {value: @:nullSafety(Off) (getFunc(key) : V), key: key};
    }

}

@:coreType
@:runtimeValue
abstract Map<K, V> {
    @:pure private extern static function _create<T>(): T;
    private extern static function _set<K, V>(m: Map<K, V>, key: K, value: V): Void;

    @:pure public inline function new() {
        this = _create();
    }

    @:arrayAccess
    public inline extern function set(key: K, value: V): Void {
        _set(this, key, value);
    }

    @:arrayAccess
    @:pure
    public inline extern function get(key: K): V {
        return Syntax.code("{0}[{1}]", this, (cast key : K));
    }

    public inline extern function exists(key: K): Bool {
        Syntax.code("_, ok := {0}[{1}]", this, (cast key : K));
        return Syntax.code("ok");
    }

    public inline extern function remove(key: K): Void {
        Syntax.code("delete({0}, {1})", this, (cast key : K));
    }

    public inline extern function size(): GoInt {
        return Syntax.code("len({0})", this);
    }

    public inline extern function keys(): Slice<K> {
        var keys: Slice<K> = new Slice();
        untyped __go__("for k := range {0} {{1} = append({1}, k)}", this, keys);

        return keys;
    }

    public inline extern function values(): Slice<V> {
        var values: Slice<V> = new Slice();
        untyped __go__("for _, v := range {0} {{1} = append({1}, v)}", this, values);

        return values;
    }

    public inline extern function copy(): Map<K, V> {
        var newMap: Map<K, V> = new Map();
        Syntax.code("for k, v := range {0} {{1}[k] = v}", this, newMap);

        return newMap;
    }
    public inline extern function iterator(): ArrayIterator<V> {
        return new ArrayIterator(this.values().toArray());
    }

    public inline extern function keyValueIterator(): GoMapKeyValueIterator<K, V> {
        return new GoMapKeyValueIterator(this.keys().iterator(), get);
    }

    public inline extern function clear(): Void {
        Syntax.code("clear({0})", this);
    }

}