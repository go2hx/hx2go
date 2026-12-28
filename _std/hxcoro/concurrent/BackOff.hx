package hxcoro.concurrent;

class BackOff {

    public static inline function backOff(): Void {
        go.Runtime.gosched();
    }

}
