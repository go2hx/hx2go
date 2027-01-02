package go.hash.adler32;

@:forward
@:go.Type({ name: "digest", instanceName: "adler32.digest", imports: ["hash/adler32"] })
extern abstract Digest(_Digest) from _Digest to _Digest {

    @:from static extern inline function fromBasic(value: go.UInt32): Digest {
        return _DigestConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Digest {
        return _DigestConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Digest, b: Digest): Digest {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Digest, b: Digest): Digest {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Digest, b: Digest): Digest {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Digest, b: Digest): Digest {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Digest, b: Digest): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Digest, b: Digest): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Digest, b: Digest): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Digest, b: Digest): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Digest, b: Digest): Digest {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Digest, b: Digest): Digest {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Digest, b: Digest): Digest {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Digest, b: Digest): Digest {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "digest", instanceName: "adler32.digest", imports: ["hash/adler32"] })
private extern class _Digest {

    @:native("AppendBinary") function appendBinary(b: go.Slice<go.Byte>): (go.Result<go.Slice<go.Byte>>);
    @:native("BlockSize") function blockSize(): (go.GoInt);
    @:native("Clone") function clone(): (go.Result<go.hash.Cloner>);
    @:native("MarshalBinary") function marshalBinary(): (go.Result<go.Slice<go.Byte>>);
    @:native("Reset") function reset(): Void;
    @:native("Size") function size(): (go.GoInt);
    @:native("Sum") function sum(_in: go.Slice<go.Byte>): (go.Slice<go.Byte>);
    @:native("Sum32") function sum32(): (go.UInt32);
    @:native("UnmarshalBinary") function unmarshalBinary(b: go.Slice<go.Byte>): (go.Error);
    @:native("Write") function write(p: go.Slice<go.Byte>): (go.Result<go.GoInt>);

}

@:go.Type({ name: "adler32", instanceName: "adler32.adler32", imports: ["hash/adler32"] })
private extern class _DigestConv {

    @:pure @:native("digest") static function of<T>(value: T): _Digest;

}