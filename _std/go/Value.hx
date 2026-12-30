package go;

@:runtimeValue
@:forward
@:forwardStatics
@:forward.new
@:go.AbstractNoGenericErasure
@:semantics(reference)
extern abstract Value<T>(T) {

    @:from
    @:pure public static extern inline function of<T>(x: T): Value<T> {
        return cast x;
    }

    @:to
    @:pure
    private extern inline function norm(): T {
        var tmp: Value<T> = this;
        return cast tmp;
    }

}