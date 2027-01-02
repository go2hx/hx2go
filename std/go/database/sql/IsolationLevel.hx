package go.database.sql;

/**
    IsolationLevel is the transaction isolation level used in [TxOptions].
**/
@:forward
@:go.Type({ name: "IsolationLevel", instanceName: "sql.IsolationLevel", imports: ["database/sql"] })
extern abstract IsolationLevel(_IsolationLevel) from _IsolationLevel to _IsolationLevel {

    @:from static extern inline function fromBasic(value: go.GoInt): IsolationLevel {
        return _IsolationLevelConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): IsolationLevel {
        return _IsolationLevelConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: IsolationLevel, b: IsolationLevel): IsolationLevel {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: IsolationLevel, b: IsolationLevel): IsolationLevel {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: IsolationLevel, b: IsolationLevel): IsolationLevel {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: IsolationLevel, b: IsolationLevel): IsolationLevel {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: IsolationLevel, b: IsolationLevel): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: IsolationLevel, b: IsolationLevel): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: IsolationLevel, b: IsolationLevel): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: IsolationLevel, b: IsolationLevel): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: IsolationLevel, b: IsolationLevel): IsolationLevel {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: IsolationLevel, b: IsolationLevel): IsolationLevel {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: IsolationLevel, b: IsolationLevel): IsolationLevel {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: IsolationLevel, b: IsolationLevel): IsolationLevel {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "IsolationLevel", instanceName: "sql.IsolationLevel", imports: ["database/sql"] })
private extern class _IsolationLevel {

    /**
        String returns the name of the transaction isolation level.
    **/
    @:native("String") function string(): (String);

}

@:go.Type({ name: "sql", instanceName: "sql.sql", imports: ["database/sql"] })
private extern class _IsolationLevelConv {

    @:pure @:native("IsolationLevel") static function of<T>(value: T): _IsolationLevel;

}