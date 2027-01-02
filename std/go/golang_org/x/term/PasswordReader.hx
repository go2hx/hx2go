package go.golang_org.x.term;

@:forward
@:go.Type({ name: "passwordReader", instanceName: "term.passwordReader", imports: ["golang.org/x/term"] })
extern abstract PasswordReader(_PasswordReader) from _PasswordReader to _PasswordReader {

    @:from static extern inline function fromBasic(value: go.GoInt): PasswordReader {
        return _PasswordReaderConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): PasswordReader {
        return _PasswordReaderConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: PasswordReader, b: PasswordReader): PasswordReader {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: PasswordReader, b: PasswordReader): PasswordReader {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: PasswordReader, b: PasswordReader): PasswordReader {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: PasswordReader, b: PasswordReader): PasswordReader {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: PasswordReader, b: PasswordReader): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: PasswordReader, b: PasswordReader): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: PasswordReader, b: PasswordReader): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: PasswordReader, b: PasswordReader): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: PasswordReader, b: PasswordReader): PasswordReader {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: PasswordReader, b: PasswordReader): PasswordReader {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: PasswordReader, b: PasswordReader): PasswordReader {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: PasswordReader, b: PasswordReader): PasswordReader {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "passwordReader", instanceName: "term.passwordReader", imports: ["golang.org/x/term"] })
private extern class _PasswordReader {

    @:native("Read") function read(buf: go.Slice<go.Byte>): (go.Result<go.GoInt>);

}

@:go.Type({ name: "term", instanceName: "term.term", imports: ["golang.org/x/term"] })
private extern class _PasswordReaderConv {

    @:pure @:native("passwordReader") static function of<T>(value: T): _PasswordReader;

}