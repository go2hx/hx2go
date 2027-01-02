package go.time;

/**
    A Duration represents the elapsed time between two instants
    as an int64 nanosecond count. The representation limits the
    largest representable duration to approximately 290 years.
**/
@:forward
@:go.Type({ name: "Duration", instanceName: "time.Duration", imports: ["time"] })
extern abstract Duration(_Duration) from _Duration to _Duration {

    @:from static extern inline function fromBasic(value: go.Int64): Duration {
        return _DurationConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Duration {
        return _DurationConv.of(value);
    }

    @:to extern inline function toBasic(): go.Int64 {
        return go.Syntax.code("int64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Duration, b: Duration): Duration {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Duration, b: Duration): Duration {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Duration, b: Duration): Duration {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Duration, b: Duration): Duration {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Duration, b: Duration): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Duration, b: Duration): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Duration, b: Duration): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Duration, b: Duration): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Duration, b: Duration): Duration {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Duration, b: Duration): Duration {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Duration, b: Duration): Duration {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Duration, b: Duration): Duration {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Duration", instanceName: "time.Duration", imports: ["time"] })
private extern class _Duration {

    /**
        Abs returns the absolute value of d.
        As a special case, Duration([math.MinInt64]) is converted to Duration([math.MaxInt64]),
        reducing its magnitude by 1 nanosecond.
    **/
    @:native("Abs") function abs(): (go.time.Duration);
    /**
        Hours returns the duration as a floating point number of hours.
    **/
    @:native("Hours") function hours(): (Float);
    /**
        Microseconds returns the duration as an integer microsecond count.
    **/
    @:native("Microseconds") function microseconds(): (go.Int64);
    /**
        Milliseconds returns the duration as an integer millisecond count.
    **/
    @:native("Milliseconds") function milliseconds(): (go.Int64);
    /**
        Minutes returns the duration as a floating point number of minutes.
    **/
    @:native("Minutes") function minutes(): (Float);
    /**
        Nanoseconds returns the duration as an integer nanosecond count.
    **/
    @:native("Nanoseconds") function nanoseconds(): (go.Int64);
    /**
        Round returns the result of rounding d to the nearest multiple of m.
        The rounding behavior for halfway values is to round away from zero.
        If the result exceeds the maximum (or minimum)
        value that can be stored in a [Duration],
        Round returns the maximum (or minimum) duration.
        If m <= 0, Round returns d unchanged.
    **/
    @:native("Round") function round(m: go.time.Duration): (go.time.Duration);
    /**
        Seconds returns the duration as a floating point number of seconds.
    **/
    @:native("Seconds") function seconds(): (Float);
    /**
        String returns a string representing the duration in the form "72h3m0.5s".
        Leading zero units are omitted. As a special case, durations less than one
        second format use a smaller unit (milli-, micro-, or nanoseconds) to ensure
        that the leading digit is non-zero. The zero duration formats as 0s.
    **/
    @:native("String") function string(): (String);
    /**
        Truncate returns the result of rounding d toward zero to a multiple of m.
        If m <= 0, Truncate returns d unchanged.
    **/
    @:native("Truncate") function truncate(m: go.time.Duration): (go.time.Duration);

}

@:go.Type({ name: "time", instanceName: "time.time", imports: ["time"] })
private extern class _DurationConv {

    @:pure @:native("Duration") static function of<T>(value: T): _Duration;

}