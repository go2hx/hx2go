package go.io.fs;

/**
    A FileMode represents a file's mode and permission bits.
    The bits have the same definition on all systems, so that
    information about files can be moved from one system
    to another portably. Not all bits apply to all systems.
    The only required bit is [ModeDir] for directories.
**/
@:forward
@:go.Type({ name: "FileMode", instanceName: "fs.FileMode", imports: ["io/fs"] })
extern abstract FileMode(_FileMode) from _FileMode to _FileMode {

    @:from static extern inline function fromBasic(value: go.UInt32): FileMode {
        return _FileModeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): FileMode {
        return _FileModeConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt32 {
        return go.Syntax.code("uint32({0})", this);
    }

    @:op(A + B) static extern inline function add(a: FileMode, b: FileMode): FileMode {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: FileMode, b: FileMode): FileMode {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: FileMode, b: FileMode): FileMode {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: FileMode, b: FileMode): FileMode {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: FileMode, b: FileMode): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: FileMode, b: FileMode): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: FileMode, b: FileMode): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: FileMode, b: FileMode): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: FileMode, b: FileMode): FileMode {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: FileMode, b: FileMode): FileMode {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: FileMode, b: FileMode): FileMode {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: FileMode, b: FileMode): FileMode {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "FileMode", instanceName: "fs.FileMode", imports: ["io/fs"] })
private extern class _FileMode {

    /**
        IsDir reports whether m describes a directory.
        That is, it tests for the [ModeDir] bit being set in m.
    **/
    @:native("IsDir") function isDir(): (Bool);
    /**
        IsRegular reports whether m describes a regular file.
        That is, it tests that no mode type bits are set.
    **/
    @:native("IsRegular") function isRegular(): (Bool);
    /**
        Perm returns the Unix permission bits in m (m & [ModePerm]).
    **/
    @:native("Perm") function perm(): (go.io.fs.FileMode);
    @:native("String") function string(): (String);
    /**
        Type returns type bits in m (m & [ModeType]).
    **/
    @:native("Type") function type(): (go.io.fs.FileMode);

}

@:go.Type({ name: "fs", instanceName: "fs.fs", imports: ["io/fs"] })
private extern class _FileModeConv {

    @:pure @:native("FileMode") static function of<T>(value: T): _FileMode;

}