package go.os.signal;

@:structInit
@:go.Type({ name: "handler", instanceName: "signal.handler", imports: ["os/signal"] })
extern class Handler {

    function new();

}