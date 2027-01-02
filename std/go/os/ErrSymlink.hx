package go.os;

@:forward
@:go.Type({ name: "errSymlink", instanceName: "os.errSymlink", imports: ["os"] })
extern abstract ErrSymlink(_ErrSymlink) from _ErrSymlink to _ErrSymlink {

    @:from static extern inline function fromBasic(value: String): ErrSymlink {
        return _ErrSymlinkConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "errSymlink", instanceName: "os.errSymlink", imports: ["os"] })
private extern class _ErrSymlink {

    @:native("Error") function error(): (String);

}

@:go.Type({ name: "os", instanceName: "os.os", imports: ["os"] })
private extern class _ErrSymlinkConv {

    @:pure @:native("errSymlink") static function of<T>(value: T): _ErrSymlink;

}