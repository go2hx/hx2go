package go.net.textproto;

/**
    A ProtocolError describes a protocol violation such
    as an invalid response or a hung-up connection.
**/
@:forward
@:go.Type({ name: "ProtocolError", instanceName: "textproto.ProtocolError", imports: ["net/textproto"] })
extern abstract ProtocolError(_ProtocolError) from _ProtocolError to _ProtocolError {

    @:from static extern inline function fromBasic(value: String): ProtocolError {
        return _ProtocolErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "ProtocolError", instanceName: "textproto.ProtocolError", imports: ["net/textproto"] })
private extern class _ProtocolError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "textproto", instanceName: "textproto.textproto", imports: ["net/textproto"] })
private extern class _ProtocolErrorConv {

    @:pure @:native("ProtocolError") static function of<T>(value: T): _ProtocolError;

}