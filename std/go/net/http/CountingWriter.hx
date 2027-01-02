package go.net.http;

@:forward
@:go.Type({ name: "countingWriter", instanceName: "http.countingWriter", imports: ["net/http"] })
extern abstract CountingWriter(_CountingWriter) from _CountingWriter to _CountingWriter {

    @:from static extern inline function fromBasic(value: go.Int64): CountingWriter {
        return _CountingWriterConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): CountingWriter {
        return _CountingWriterConv.of(value);
    }

    @:to extern inline function toBasic(): go.Int64 {
        return go.Syntax.code("int64({0})", this);
    }

    @:op(A + B) static extern inline function add(a: CountingWriter, b: CountingWriter): CountingWriter {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: CountingWriter, b: CountingWriter): CountingWriter {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: CountingWriter, b: CountingWriter): CountingWriter {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: CountingWriter, b: CountingWriter): CountingWriter {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: CountingWriter, b: CountingWriter): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: CountingWriter, b: CountingWriter): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: CountingWriter, b: CountingWriter): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: CountingWriter, b: CountingWriter): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: CountingWriter, b: CountingWriter): CountingWriter {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: CountingWriter, b: CountingWriter): CountingWriter {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: CountingWriter, b: CountingWriter): CountingWriter {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: CountingWriter, b: CountingWriter): CountingWriter {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "countingWriter", instanceName: "http.countingWriter", imports: ["net/http"] })
private extern class _CountingWriter {

    @:native("Write") function write(p: go.Slice<go.Byte>): (go.Result<go.GoInt>);

}

@:go.Type({ name: "http", instanceName: "http.http", imports: ["net/http"] })
private extern class _CountingWriterConv {

    @:pure @:native("countingWriter") static function of<T>(value: T): _CountingWriter;

}