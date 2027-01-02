package go.runtime;

@:forward
@:go.Type({ name: "plainError", instanceName: "runtime.plainError", imports: ["runtime"] })
extern abstract PlainError(_PlainError) from _PlainError to _PlainError {

    @:from static extern inline function fromBasic(value: String): PlainError {
        return _PlainErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "plainError", instanceName: "runtime.plainError", imports: ["runtime"] })
private extern class _PlainError {

    @:native("Error") function error(): (String);
    @:native("RuntimeError") function runtimeError(): Void;

}

@:go.Type({ name: "runtime", instanceName: "runtime.runtime", imports: ["runtime"] })
private extern class _PlainErrorConv {

    @:pure @:native("plainError") static function of<T>(value: T): _PlainError;

}