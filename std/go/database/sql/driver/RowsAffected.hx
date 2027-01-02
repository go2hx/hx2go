package go.database.sql.driver;

/**
    RowsAffected implements [Result] for an INSERT or UPDATE operation
    which mutates a number of rows.
**/
@:forward
@:go.Type({ name: "RowsAffected", instanceName: "driver.RowsAffected", imports: ["database/sql/driver"] })
extern abstract RowsAffected(_RowsAffected) from _RowsAffected to _RowsAffected {

    @:from static extern inline function fromBasic(value: go.Int64): RowsAffected {
        return _RowsAffectedConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): RowsAffected {
        return _RowsAffectedConv.of(value);
    }

    @:to extern inline function toBasic(): go.Int64 {
        return go.Syntax.code("int64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: RowsAffected, b: RowsAffected): RowsAffected {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: RowsAffected, b: RowsAffected): RowsAffected {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: RowsAffected, b: RowsAffected): RowsAffected {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: RowsAffected, b: RowsAffected): RowsAffected {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: RowsAffected, b: RowsAffected): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: RowsAffected, b: RowsAffected): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: RowsAffected, b: RowsAffected): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: RowsAffected, b: RowsAffected): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: RowsAffected, b: RowsAffected): RowsAffected {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: RowsAffected, b: RowsAffected): RowsAffected {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: RowsAffected, b: RowsAffected): RowsAffected {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: RowsAffected, b: RowsAffected): RowsAffected {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "RowsAffected", instanceName: "driver.RowsAffected", imports: ["database/sql/driver"] })
private extern class _RowsAffected {

    @:native("LastInsertId") function lastInsertId(): (go.Result<go.Int64>);
    @:native("RowsAffected") function rowsAffected(): (go.Result<go.Int64>);

}

@:go.Type({ name: "driver", instanceName: "driver.driver", imports: ["database/sql/driver"] })
private extern class _RowsAffectedConv {

    @:pure @:native("RowsAffected") static function of<T>(value: T): _RowsAffected;

}