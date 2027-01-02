package go.debug.elf;

/**
    VersionIndex is the type of a [Symbol] version index.
**/
@:forward
@:go.Type({ name: "VersionIndex", instanceName: "elf.VersionIndex", imports: ["debug/elf"] })
extern abstract VersionIndex(_VersionIndex) from _VersionIndex to _VersionIndex {

    @:from static extern inline function fromBasic(value: go.UInt16): VersionIndex {
        return _VersionIndexConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): VersionIndex {
        return _VersionIndexConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt16 {
        return go.Syntax.code("uint16({0})", this);
    }

    @:op(A + B) static extern inline function add(a: VersionIndex, b: VersionIndex): VersionIndex {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: VersionIndex, b: VersionIndex): VersionIndex {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: VersionIndex, b: VersionIndex): VersionIndex {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: VersionIndex, b: VersionIndex): VersionIndex {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: VersionIndex, b: VersionIndex): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: VersionIndex, b: VersionIndex): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: VersionIndex, b: VersionIndex): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: VersionIndex, b: VersionIndex): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: VersionIndex, b: VersionIndex): VersionIndex {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: VersionIndex, b: VersionIndex): VersionIndex {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: VersionIndex, b: VersionIndex): VersionIndex {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: VersionIndex, b: VersionIndex): VersionIndex {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "VersionIndex", instanceName: "elf.VersionIndex", imports: ["debug/elf"] })
private extern class _VersionIndex {

    /**
        Index returns the version index.
        If this is the value 0, it means that the symbol is local,
        and is not visible externally.
        If this is the value 1, it means that the symbol is in the base version,
        and has no specific version; it may or may not match a
        [DynamicVersion.Index] in the slice returned by [File.DynamicVersions].
        Other values will match either [DynamicVersion.Index]
        in the slice returned by [File.DynamicVersions],
        or [DynamicVersionDep.Index] in the Needs field
        of the elements of the slice returned by [File.DynamicVersionNeeds].
        In general, a defined symbol will have an index referring
        to DynamicVersions, and an undefined symbol will have an index
        referring to some version in DynamicVersionNeeds.
    **/
    @:native("Index") function index(): (go.UInt16);
    /**
        IsHidden reports whether the symbol is hidden within the version.
        This means that the symbol can only be seen by specifying the exact version.
    **/
    @:native("IsHidden") function isHidden(): (Bool);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _VersionIndexConv {

    @:pure @:native("VersionIndex") static function of<T>(value: T): _VersionIndex;

}