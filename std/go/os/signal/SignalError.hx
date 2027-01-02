package go.os.signal;

@:forward
@:go.Type({ name: "signalError", instanceName: "signal.signalError", imports: ["os/signal"] })
extern abstract SignalError(_SignalError) from _SignalError to _SignalError {

    @:from static extern inline function fromBasic(value: String): SignalError {
        return _SignalErrorConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "signalError", instanceName: "signal.signalError", imports: ["os/signal"] })
private extern class _SignalError {

    @:native("Error") function error(): (String);
    @:native("Is") function _is(target: go.Error): (Bool);

}

@:go.Type({ name: "signal", instanceName: "signal.signal", imports: ["os/signal"] })
private extern class _SignalErrorConv {

    @:pure @:native("signalError") static function of<T>(value: T): _SignalError;

}