package go;
import haxe.Rest;

@:coreType
@:runtimeValue
extern abstract Slice<T> {
    @:pure private extern static function _create<T>(length:Int): T;
    private extern static function _set<T>(s: Slice<T>, index: Int, value: T): Void;

    public var length(get, never): GoInt;
    private inline function get_length(): GoInt {
        return Go.len(this);
    }

    public var capacity(get, never): GoInt;
    private inline function get_capacity(): GoInt {
        return Go.cap(this);
    }

    public inline function new(?length:Int) {
        this = _create(length ?? 0);
    }

    public inline function append(v: T): Slice<T> {
        return Go.append(this, v);
    }

    public inline function copy(src: Slice<T>): GoInt {
        return Go.copy(this, src);
    }

    // note: marked as extern to force inline
    @:arrayAccess @:pure private extern inline function get(index: Int): T {
        return Syntax.code("{0}[{1}]", (this : Slice<T>), (index : Int));
    }

    // note: marked as extern to force inline
    @:arrayAccess private extern inline overload function set(index: Int, value: T): T {
        _set(this, index, value);
        return value; // statement cannot be used as expression
    }

    public inline function iterator(): Iterator<T> {
        return toArray().iterator();
    }

    @:pure public inline extern overload function slice(low: GoInt, high: GoInt, max: GoInt): Slice<T> {
        return Syntax.code("{0}[{1}:{2}:{3}]", (this : Slice<T>), (low : GoInt), (high : GoInt), (max : GoInt));
    }

    @:pure public inline extern overload function slice(low: GoInt, high: GoInt): Slice<T> {
        return Syntax.code("{0}[{1}:{2}]", (this : Slice<T>), (low : GoInt), (high : GoInt));
    }

    @:pure public inline extern overload function slice(low: GoInt): Slice<T> {
        return Syntax.code("{0}[{1}:]", (this : Slice<T>), (low : GoInt));
    }

    @:pure public inline extern overload function sliceEnd(high: GoInt): Slice<T> {
        return Syntax.code("{0}[:{1}]", (this : Slice<T>), (high : GoInt));
    }

    @:to public inline function toArray(): Array<T> {
        var self: Slice<T> = this;
        return Syntax.code("HxMakeArray({0}...)", self);
    }

    @:from public static inline function fromArray<T>(arr: Array<T>): Slice<T> {
        var self: Array<T> = arr;
        return Syntax.code("{0}.Underlying()", self);
    }

    @:from public static inline function fromBytes(b: haxe.io.Bytes): Slice<Byte> {
        return b.getData();
    }

    @:from public static inline function fromString(str: String): Slice<Byte> {
        return cast str;
    }

    @:to public static inline function toString(s: Slice<Byte>): String {
        return Syntax.code("string({0})", s);
    }

    @:to public static inline function toBytes(s: Slice<Byte>): haxe.io.Bytes {
        var s:Array<Byte> = s.toArray();
        return haxe.io.Bytes.ofData(s);
    }

}