package unit;

#if go

import go.Syntax;
import go.net.Http;
import go.net.http.HandlerFunc;
import go.net.http.Server;
import go.Net;

class HttpServer {
    public static function create(f:HandlerFunc, port:Int):Void->Void {
        var listener = go.Net.listen("tcp", ':$port').sure();

        var mux = Http.newServeMux();
        var server:Server = {handler: mux};
        mux.handleFunc("/", f);

        Syntax.go(() -> {
            var err = server.serve(listener);
            if (err != Http.errServerClosed) {
                throw err;
            }
        });

        return () -> server.close().sure();
    }
}
#end

function main() {}