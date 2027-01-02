package go.crypto.tls;

/**
    QUICEncryptionLevel represents a QUIC encryption level used to transmit
    handshake messages.
**/
@:forward
@:go.Type({ name: "QUICEncryptionLevel", instanceName: "tls.QUICEncryptionLevel", imports: ["crypto/tls"] })
extern abstract QUICEncryptionLevel(_QUICEncryptionLevel) from _QUICEncryptionLevel to _QUICEncryptionLevel {

    @:from static extern inline function fromBasic(value: go.GoInt): QUICEncryptionLevel {
        return _QUICEncryptionLevelConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): QUICEncryptionLevel {
        return _QUICEncryptionLevelConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: QUICEncryptionLevel, b: QUICEncryptionLevel): QUICEncryptionLevel {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: QUICEncryptionLevel, b: QUICEncryptionLevel): QUICEncryptionLevel {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: QUICEncryptionLevel, b: QUICEncryptionLevel): QUICEncryptionLevel {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: QUICEncryptionLevel, b: QUICEncryptionLevel): QUICEncryptionLevel {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: QUICEncryptionLevel, b: QUICEncryptionLevel): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: QUICEncryptionLevel, b: QUICEncryptionLevel): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: QUICEncryptionLevel, b: QUICEncryptionLevel): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: QUICEncryptionLevel, b: QUICEncryptionLevel): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: QUICEncryptionLevel, b: QUICEncryptionLevel): QUICEncryptionLevel {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: QUICEncryptionLevel, b: QUICEncryptionLevel): QUICEncryptionLevel {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: QUICEncryptionLevel, b: QUICEncryptionLevel): QUICEncryptionLevel {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: QUICEncryptionLevel, b: QUICEncryptionLevel): QUICEncryptionLevel {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "QUICEncryptionLevel", instanceName: "tls.QUICEncryptionLevel", imports: ["crypto/tls"] })
private extern class _QUICEncryptionLevel {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "tls", instanceName: "tls.tls", imports: ["crypto/tls"] })
private extern class _QUICEncryptionLevelConv {

    @:pure @:native("QUICEncryptionLevel") static function of<T>(value: T): _QUICEncryptionLevel;

}