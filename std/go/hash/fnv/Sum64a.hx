package go.hash.fnv;

@:forward
@:go.Type({ name: "sum64a", instanceName: "fnv.sum64a", imports: ["hash/fnv"] })
extern abstract Sum64a(_Sum64a) from _Sum64a to _Sum64a {

    @:from static extern inline function fromBasic(value: go.UInt64): Sum64a {
        return _Sum64aConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Sum64a {
        return _Sum64aConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt64 {
        return go.Syntax.code("uint64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Sum64a, b: Sum64a): Sum64a {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Sum64a, b: Sum64a): Sum64a {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Sum64a, b: Sum64a): Sum64a {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Sum64a, b: Sum64a): Sum64a {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Sum64a, b: Sum64a): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Sum64a, b: Sum64a): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Sum64a, b: Sum64a): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Sum64a, b: Sum64a): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Sum64a, b: Sum64a): Sum64a {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Sum64a, b: Sum64a): Sum64a {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Sum64a, b: Sum64a): Sum64a {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Sum64a, b: Sum64a): Sum64a {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "sum64a", instanceName: "fnv.sum64a", imports: ["hash/fnv"] })
private extern class _Sum64a {

    @:native("AppendBinary") function appendBinary(b: go.Slice<go.Byte>): (go.Result<go.Slice<go.Byte>>);
    @:native("BlockSize") function blockSize(): (go.GoInt);
    @:native("Clone") function clone(): (go.Result<go.hash.Cloner>);
    @:native("MarshalBinary") function marshalBinary(): (go.Result<go.Slice<go.Byte>>);
    @:native("Reset") function reset(): Void;
    @:native("Size") function size(): (go.GoInt);
    @:native("Sum") function sum(_in: go.Slice<go.Byte>): (go.Slice<go.Byte>);
    @:native("Sum64") function sum64(): (go.UInt64);
    @:native("UnmarshalBinary") function unmarshalBinary(b: go.Slice<go.Byte>): (go.Error);
    @:native("Write") function write(data: go.Slice<go.Byte>): (go.Result<go.GoInt>);

}

@:go.Type({ name: "fnv", instanceName: "fnv.fnv", imports: ["hash/fnv"] })
private extern class _Sum64aConv {

    @:pure @:native("sum64a") static function of<T>(value: T): _Sum64a;

}