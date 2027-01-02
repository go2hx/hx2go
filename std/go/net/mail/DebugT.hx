package go.net.mail;

@:forward
@:go.Type({ name: "debugT", instanceName: "mail.debugT", imports: ["net/mail"] })
extern abstract DebugT(_DebugT) from _DebugT to _DebugT {

    @:from static extern inline function fromBasic(value: Bool): DebugT {
        return _DebugTConv.of(value);
    }

    @:to extern inline function toBasic(): Bool {
        return go.Syntax.code("bool({0})", this);
    }

}

@:go.Type({ name: "debugT", instanceName: "mail.debugT", imports: ["net/mail"] })
private extern class _DebugT {

    @:native("Printf") function printf(format: String, args: haxe.Rest<Dynamic>): Void;

}

@:go.Type({ name: "mail", instanceName: "mail.mail", imports: ["net/mail"] })
private extern class _DebugTConv {

    @:pure @:native("debugT") static function of<T>(value: T): _DebugT;

}