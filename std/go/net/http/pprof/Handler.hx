package go.net.http.pprof;

@:forward
@:go.Type({ name: "handler", instanceName: "pprof.handler", imports: ["net/http/pprof"] })
extern abstract Handler(_Handler) from _Handler to _Handler {

    @:from static extern inline function fromBasic(value: String): Handler {
        return _HandlerConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "handler", instanceName: "pprof.handler", imports: ["net/http/pprof"] })
private extern class _Handler {

    @:native("ServeHTTP") function serveHTTP(w: go.net.http.ResponseWriter, r: go.Pointer<go.net.http.Request>): Void;

}

@:go.Type({ name: "pprof", instanceName: "pprof.pprof", imports: ["net/http/pprof"] })
private extern class _HandlerConv {

    @:pure @:native("handler") static function of<T>(value: T): _Handler;

}