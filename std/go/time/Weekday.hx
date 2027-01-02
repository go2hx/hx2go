package go.time;

/**
    A Weekday specifies a day of the week (Sunday = 0, ...).
**/
@:forward
@:go.Type({ name: "Weekday", instanceName: "time.Weekday", imports: ["time"] })
extern abstract Weekday(_Weekday) from _Weekday to _Weekday {

    @:from static extern inline function fromBasic(value: go.GoInt): Weekday {
        return _WeekdayConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Weekday {
        return _WeekdayConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Weekday, b: Weekday): Weekday {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Weekday, b: Weekday): Weekday {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Weekday, b: Weekday): Weekday {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Weekday, b: Weekday): Weekday {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Weekday, b: Weekday): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Weekday, b: Weekday): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Weekday, b: Weekday): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Weekday, b: Weekday): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Weekday, b: Weekday): Weekday {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Weekday, b: Weekday): Weekday {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Weekday, b: Weekday): Weekday {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Weekday, b: Weekday): Weekday {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Weekday", instanceName: "time.Weekday", imports: ["time"] })
private extern class _Weekday {

    /**
        String returns the English name of the day ("Sunday", "Monday", ...).
    **/
    @:native("String") function string(): (String);

}

@:go.Type({ name: "time", instanceName: "time.time", imports: ["time"] })
private extern class _WeekdayConv {

    @:pure @:native("Weekday") static function of<T>(value: T): _Weekday;

}