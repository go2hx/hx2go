package go.runtime;

@:forward
@:go.Type({ name: "errorString", instanceName: "runtime.errorString", imports: ["runtime"] })
extern abstract ErrorString(_ErrorString) from _ErrorString to _ErrorString {

    @:from static extern inline function fromBasic(value: String): ErrorString {
        return _ErrorStringConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "errorString", instanceName: "runtime.errorString", imports: ["runtime"] })
private extern class _ErrorString {

    @:native("Error") function error(): (String);
    @:native("RuntimeError") function runtimeError(): Void;

}

@:go.Type({ name: "runtime", instanceName: "runtime.runtime", imports: ["runtime"] })
private extern class _ErrorStringConv {

    @:pure @:native("errorString") static function of<T>(value: T): _ErrorString;

}