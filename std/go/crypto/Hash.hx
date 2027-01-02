package go.crypto;

/**
    Hash identifies a cryptographic hash function that is implemented in another
    package.
**/
@:forward
@:go.Type({ name: "Hash", instanceName: "crypto.Hash", imports: ["crypto"] })
extern abstract Hash(_Hash) from _Hash to _Hash {

    @:from static extern inline function fromBasic(value: go.GoUInt): Hash {
        return _HashConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Hash {
        return _HashConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoUInt {
        return go.Syntax.code("uint({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Hash, b: Hash): Hash {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Hash, b: Hash): Hash {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Hash, b: Hash): Hash {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Hash, b: Hash): Hash {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Hash, b: Hash): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Hash, b: Hash): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Hash, b: Hash): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Hash, b: Hash): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Hash, b: Hash): Hash {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Hash, b: Hash): Hash {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Hash, b: Hash): Hash {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Hash, b: Hash): Hash {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Hash", instanceName: "crypto.Hash", imports: ["crypto"] })
private extern class _Hash {

    /**
        Available reports whether the given hash function is linked into the binary.
    **/
    @:native("Available") function available(): (Bool);
    /**
        HashFunc simply returns the value of h so that [Hash] implements [SignerOpts].
    **/
    @:native("HashFunc") function hashFunc(): (go.crypto.Hash);
    /**
        New returns a new hash.Hash calculating the given hash function. New panics
        if the hash function is not linked into the binary.
    **/
    @:native("New") function _new(): (go.hash.Hash);
    /**
        Size returns the length, in bytes, of a digest resulting from the given hash
        function. It doesn't require that the hash function in question be linked
        into the program.
    **/
    @:native("Size") function size(): (go.GoInt);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "crypto", instanceName: "crypto.crypto", imports: ["crypto"] })
private extern class _HashConv {

    @:pure @:native("Hash") static function of<T>(value: T): _Hash;

}