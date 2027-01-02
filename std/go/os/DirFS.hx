package go.os;

@:forward
@:go.Type({ name: "dirFS", instanceName: "os.dirFS", imports: ["os"] })
extern abstract DirFS(_DirFS) from _DirFS to _DirFS {

    @:from static extern inline function fromBasic(value: String): DirFS {
        return _DirFSConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "dirFS", instanceName: "os.dirFS", imports: ["os"] })
private extern class _DirFS {

    @:native("Lstat") function lstat(name: String): (go.Result<go.io.fs.FileInfo>);
    @:native("Open") function open(name: String): (go.Result<go.io.fs.File>);
    @:native("ReadDir") function readDir(name: String): (go.Result<go.Slice<go.os.DirEntry>>);
    @:native("ReadFile") function readFile(name: String): (go.Result<go.Slice<go.Byte>>);
    @:native("ReadLink") function readLink(name: String): (go.Result<String>);
    @:native("Stat") function stat(name: String): (go.Result<go.io.fs.FileInfo>);

}

@:go.Type({ name: "os", instanceName: "os.os", imports: ["os"] })
private extern class _DirFSConv {

    @:pure @:native("dirFS") static function of<T>(value: T): _DirFS;

}