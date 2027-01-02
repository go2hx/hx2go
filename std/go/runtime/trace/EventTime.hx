package go.runtime.trace;

@:forward
@:go.Type({ name: "eventTime", instanceName: "trace.eventTime", imports: ["runtime/trace"] })
extern abstract EventTime(_EventTime) from _EventTime to _EventTime {

    @:from static extern inline function fromBasic(value: go.Int64): EventTime {
        return _EventTimeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): EventTime {
        return _EventTimeConv.of(value);
    }

    @:to extern inline function toBasic(): go.Int64 {
        return go.Syntax.code("int64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: EventTime, b: EventTime): EventTime {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: EventTime, b: EventTime): EventTime {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: EventTime, b: EventTime): EventTime {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: EventTime, b: EventTime): EventTime {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: EventTime, b: EventTime): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: EventTime, b: EventTime): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: EventTime, b: EventTime): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: EventTime, b: EventTime): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: EventTime, b: EventTime): EventTime {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: EventTime, b: EventTime): EventTime {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: EventTime, b: EventTime): EventTime {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: EventTime, b: EventTime): EventTime {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "eventTime", instanceName: "trace.eventTime", imports: ["runtime/trace"] })
private extern class _EventTime {

    @:native("Sub") function sub(t0: go.runtime.trace.EventTime): (go.time.Duration);

}

@:go.Type({ name: "trace", instanceName: "trace.trace", imports: ["runtime/trace"] })
private extern class _EventTimeConv {

    @:pure @:native("eventTime") static function of<T>(value: T): _EventTime;

}