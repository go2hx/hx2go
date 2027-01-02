package go.image;

/**
    YCbCrSubsampleRatio is the chroma subsample ratio used in a YCbCr image.
**/
@:forward
@:go.Type({ name: "YCbCrSubsampleRatio", instanceName: "image.YCbCrSubsampleRatio", imports: ["image"] })
extern abstract YCbCrSubsampleRatio(_YCbCrSubsampleRatio) from _YCbCrSubsampleRatio to _YCbCrSubsampleRatio {

    @:from static extern inline function fromBasic(value: go.GoInt): YCbCrSubsampleRatio {
        return _YCbCrSubsampleRatioConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): YCbCrSubsampleRatio {
        return _YCbCrSubsampleRatioConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: YCbCrSubsampleRatio, b: YCbCrSubsampleRatio): YCbCrSubsampleRatio {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: YCbCrSubsampleRatio, b: YCbCrSubsampleRatio): YCbCrSubsampleRatio {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: YCbCrSubsampleRatio, b: YCbCrSubsampleRatio): YCbCrSubsampleRatio {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: YCbCrSubsampleRatio, b: YCbCrSubsampleRatio): YCbCrSubsampleRatio {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: YCbCrSubsampleRatio, b: YCbCrSubsampleRatio): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: YCbCrSubsampleRatio, b: YCbCrSubsampleRatio): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: YCbCrSubsampleRatio, b: YCbCrSubsampleRatio): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: YCbCrSubsampleRatio, b: YCbCrSubsampleRatio): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: YCbCrSubsampleRatio, b: YCbCrSubsampleRatio): YCbCrSubsampleRatio {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: YCbCrSubsampleRatio, b: YCbCrSubsampleRatio): YCbCrSubsampleRatio {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: YCbCrSubsampleRatio, b: YCbCrSubsampleRatio): YCbCrSubsampleRatio {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: YCbCrSubsampleRatio, b: YCbCrSubsampleRatio): YCbCrSubsampleRatio {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "YCbCrSubsampleRatio", instanceName: "image.YCbCrSubsampleRatio", imports: ["image"] })
private extern class _YCbCrSubsampleRatio {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "image", instanceName: "image.image", imports: ["image"] })
private extern class _YCbCrSubsampleRatioConv {

    @:pure @:native("YCbCrSubsampleRatio") static function of<T>(value: T): _YCbCrSubsampleRatio;

}