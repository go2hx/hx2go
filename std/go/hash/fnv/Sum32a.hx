package go.hash.fnv;

@:forward
@:go.Type({ name: "sum32a", instanceName: "fnv.sum32a", imports: ["hash/fnv"] })
extern abstract Sum32a(_Sum32a) from _Sum32a to _Sum32a {

    @:from static extern inline function fromBasic(value: go.UInt32): Sum32a {
        return _Sum32aConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Sum32a {
        return _Sum32aConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Sum32a, b: Sum32a): Sum32a {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Sum32a, b: Sum32a): Sum32a {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Sum32a, b: Sum32a): Sum32a {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Sum32a, b: Sum32a): Sum32a {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Sum32a, b: Sum32a): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Sum32a, b: Sum32a): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Sum32a, b: Sum32a): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Sum32a, b: Sum32a): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Sum32a, b: Sum32a): Sum32a {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Sum32a, b: Sum32a): Sum32a {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Sum32a, b: Sum32a): Sum32a {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Sum32a, b: Sum32a): Sum32a {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "sum32a", instanceName: "fnv.sum32a", imports: ["hash/fnv"] })
private extern class _Sum32a {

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
private extern class _Sum32aConv {

    @:pure @:native("sum32a") static function of<T>(value: T): _Sum32a;

}