package go.hash.fnv;

@:forward
@:go.Type({ name: "sum32", instanceName: "fnv.sum32", imports: ["hash/fnv"] })
extern abstract Sum32(_Sum32) from _Sum32 to _Sum32 {

    @:from static extern inline function fromBasic(value: go.UInt32): Sum32 {
        return _Sum32Conv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Sum32 {
        return _Sum32Conv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Sum32, b: Sum32): Sum32 {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Sum32, b: Sum32): Sum32 {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Sum32, b: Sum32): Sum32 {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Sum32, b: Sum32): Sum32 {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Sum32, b: Sum32): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Sum32, b: Sum32): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Sum32, b: Sum32): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Sum32, b: Sum32): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Sum32, b: Sum32): Sum32 {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Sum32, b: Sum32): Sum32 {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Sum32, b: Sum32): Sum32 {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Sum32, b: Sum32): Sum32 {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "sum32", instanceName: "fnv.sum32", imports: ["hash/fnv"] })
private extern class _Sum32 {

    @:native("AppendBinary") function appendBinary(b: go.Slice<go.Byte>): (go.Result<go.Slice<go.Byte>>);
    @:native("BlockSize") function blockSize(): (go.GoInt);
    @:native("Clone") function clone(): (go.Result<go.hash.Cloner>);
    @:native("MarshalBinary") function marshalBinary(): (go.Result<go.Slice<go.Byte>>);
    @:native("Reset") function reset(): Void;
    @:native("Size") function size(): (go.GoInt);
    @:native("Sum") function sum(_in: go.Slice<go.Byte>): (go.Slice<go.Byte>);
    @:native("Sum32") function sum32(): (go.UInt32);
    @:native("UnmarshalBinary") function unmarshalBinary(b: go.Slice<go.Byte>): (go.Error);
    @:native("Write") function write(data: go.Slice<go.Byte>): (go.Result<go.GoInt>);

}

@:go.Type({ name: "fnv", instanceName: "fnv.fnv", imports: ["hash/fnv"] })
private extern class _Sum32Conv {

    @:pure @:native("sum32") static function of<T>(value: T): _Sum32;

}