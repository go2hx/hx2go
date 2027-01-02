package go.time;

/**
    A Month specifies a month of the year (January = 1, ...).
**/
@:forward
@:go.Type({ name: "Month", instanceName: "time.Month", imports: ["time"] })
extern abstract Month(_Month) from _Month to _Month {

    @:from static extern inline function fromBasic(value: go.GoInt): Month {
        return _MonthConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Month {
        return _MonthConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Month, b: Month): Month {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Month, b: Month): Month {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Month, b: Month): Month {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Month, b: Month): Month {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Month, b: Month): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Month, b: Month): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Month, b: Month): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Month, b: Month): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Month, b: Month): Month {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Month, b: Month): Month {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Month, b: Month): Month {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Month, b: Month): Month {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Month", instanceName: "time.Month", imports: ["time"] })
private extern class _Month {

    /**
        String returns the English name of the month ("January", "February", ...).
    **/
    @:native("String") function string(): (String);

}

@:go.Type({ name: "time", instanceName: "time.time", imports: ["time"] })
private extern class _MonthConv {

    @:pure @:native("Month") static function of<T>(value: T): _Month;

}