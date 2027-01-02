package go.net.mail;

@:forward
@:go.Type({ name: "charsetError", instanceName: "mail.charsetError", imports: ["net/mail"] })
extern abstract CharsetError(_CharsetError) from _CharsetError to _CharsetError {

    @:from static extern inline function fromBasic(value: String): CharsetError {
        return _CharsetErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "charsetError", instanceName: "mail.charsetError", imports: ["net/mail"] })
private extern class _CharsetError {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "mail", instanceName: "mail.mail", imports: ["net/mail"] })
private extern class _CharsetErrorConv {

    @:pure @:native("charsetError") static function of<T>(value: T): _CharsetError;

}