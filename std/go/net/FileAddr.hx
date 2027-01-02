package go.net;

@:forward
@:go.Type({ name: "fileAddr", instanceName: "net.fileAddr", imports: ["net"] })
extern abstract FileAddr(_FileAddr) from _FileAddr to _FileAddr {

    @:from static extern inline function fromBasic(value: String): FileAddr {
        return _FileAddrConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "fileAddr", instanceName: "net.fileAddr", imports: ["net"] })
private extern class _FileAddr {

    @:native("Network") function network(): (String);
    @:native("String") function string(): (String);

}

@:go.Type({ name: "net", instanceName: "net.net", imports: ["net"] })
private extern class _FileAddrConv {

    @:pure @:native("fileAddr") static function of<T>(value: T): _FileAddr;

}