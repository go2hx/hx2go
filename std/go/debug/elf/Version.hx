package go.debug.elf;

/**
    Version is found in Header.Ident[EI_VERSION] and Header.Version.
**/
@:forward
@:go.Type({ name: "Version", instanceName: "elf.Version", imports: ["debug/elf"] })
extern abstract Version(_Version) from _Version to _Version {

    @:from static extern inline function fromBasic(value: go.Byte): Version {
        return _VersionConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Version {
        return _VersionConv.of(value);
    }

    @:to extern inline function toBasic(): go.Byte {
        return go.Syntax.code("byte({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Version, b: Version): Version {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Version, b: Version): Version {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Version, b: Version): Version {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Version, b: Version): Version {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Version, b: Version): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Version, b: Version): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Version, b: Version): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Version, b: Version): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Version, b: Version): Version {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Version, b: Version): Version {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Version, b: Version): Version {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Version, b: Version): Version {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Version", instanceName: "elf.Version", imports: ["debug/elf"] })
private extern class _Version {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _VersionConv {

    @:pure @:native("Version") static function of<T>(value: T): _Version;

}