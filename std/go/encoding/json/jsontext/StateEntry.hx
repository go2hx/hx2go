package go.encoding.json.jsontext;

@:forward
@:go.Type({ name: "stateEntry", instanceName: "jsontext.stateEntry", imports: ["encoding/json/jsontext"] })
extern abstract StateEntry(_StateEntry) from _StateEntry to _StateEntry {

    @:from static extern inline function fromBasic(value: go.UInt64): StateEntry {
        return _StateEntryConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): StateEntry {
        return _StateEntryConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt64 {
        return go.Syntax.code("uint64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: StateEntry, b: StateEntry): StateEntry {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: StateEntry, b: StateEntry): StateEntry {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: StateEntry, b: StateEntry): StateEntry {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: StateEntry, b: StateEntry): StateEntry {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: StateEntry, b: StateEntry): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: StateEntry, b: StateEntry): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: StateEntry, b: StateEntry): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: StateEntry, b: StateEntry): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: StateEntry, b: StateEntry): StateEntry {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: StateEntry, b: StateEntry): StateEntry {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: StateEntry, b: StateEntry): StateEntry {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: StateEntry, b: StateEntry): StateEntry {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "stateEntry", instanceName: "jsontext.stateEntry", imports: ["encoding/json/jsontext"] })
private extern class _StateEntry {

    @:native("DisableNamespace") function disableNamespace(): Void;
    @:native("Increment") function increment(): Void;
    @:native("Length") function length(): (go.Int64);
    @:native("NeedObjectName") function needObjectName(): (Bool);

}

@:go.Type({ name: "jsontext", instanceName: "jsontext.jsontext", imports: ["encoding/json/jsontext"] })
private extern class _StateEntryConv {

    @:pure @:native("stateEntry") static function of<T>(value: T): _StateEntry;

}