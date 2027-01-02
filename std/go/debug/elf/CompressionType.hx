package go.debug.elf;

/**
    Section compression type.
**/
@:forward
@:go.Type({ name: "CompressionType", instanceName: "elf.CompressionType", imports: ["debug/elf"] })
extern abstract CompressionType(_CompressionType) from _CompressionType to _CompressionType {

    @:from static extern inline function fromBasic(value: go.GoInt): CompressionType {
        return _CompressionTypeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): CompressionType {
        return _CompressionTypeConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: CompressionType, b: CompressionType): CompressionType {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: CompressionType, b: CompressionType): CompressionType {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: CompressionType, b: CompressionType): CompressionType {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: CompressionType, b: CompressionType): CompressionType {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: CompressionType, b: CompressionType): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: CompressionType, b: CompressionType): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: CompressionType, b: CompressionType): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: CompressionType, b: CompressionType): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: CompressionType, b: CompressionType): CompressionType {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: CompressionType, b: CompressionType): CompressionType {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: CompressionType, b: CompressionType): CompressionType {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: CompressionType, b: CompressionType): CompressionType {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "CompressionType", instanceName: "elf.CompressionType", imports: ["debug/elf"] })
private extern class _CompressionType {

    @:native("GoString") function goString(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "elf", instanceName: "elf.elf", imports: ["debug/elf"] })
private extern class _CompressionTypeConv {

    @:pure @:native("CompressionType") static function of<T>(value: T): _CompressionType;

}