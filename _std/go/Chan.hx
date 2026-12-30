package go;

import go.Syntax.Select;
import go.Syntax;

@:coreType
@:runtimeValue
abstract Chan<T> {
    @:pure private extern static function _create<T>(length: Int): T;

    public inline function new(length:Int = 0) {
        this = _create(length);
    }

    public extern inline function send(value: T) {
       Syntax.code("{0} <- {1}", (this : Chan<T>), (value : T));
    }

    public extern inline function trySend(value: T):Bool {
        var sent = false;
        Syntax.select(
            Select.send((this : Chan<T>), value, () -> sent = true),
            Select.defaultCase(() -> {}),
        );
        return sent;
    }

    public extern inline function receive(): T {
        return Syntax.code("<- {0}", (this : Chan<T>));
    }

    @:go.Tuple("value", "ok") public extern inline function tryReceive(): Tuple<{value:T, ok:Bool}> {
        var ret:Tuple<{value:T, ok:Bool}> = null;
        untyped __go__("{0}.Value, {0}.Ok = <- {1}", ret, (this : Chan<T>));
        return ret;
    }

    public extern inline function close() {
        Syntax.code("close({0})", (this : Chan<T>));
    }
}