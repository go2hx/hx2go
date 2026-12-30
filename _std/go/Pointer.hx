package go;

@:runtimeValue
@:forward
@:forwardStatics
@:go.AbstractNoGenericErasure
@:semantics(reference)
abstract Pointer<T>(Null<T>) {

    public var value(get, set): T;

    public static extern inline function nullPtr<T>(): Pointer<T> {
        return Syntax.code("nil");
    }

    @:from
    @:pure public static extern function addressOf<T>(x: Reference<T>): Pointer<T>;

    @:to
    @:pure private extern inline function get_value(): T {
        return cast this;
    }

    private extern inline function set_value(x: T): T {
        (Syntax.code("*{0} = {1}", (cast this : Pointer<T>), (cast x : T)) : T);
        return x;
    }

}