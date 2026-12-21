package unit;

#if go
import haxe.http.HttpBase;
import haxe.io.BytesOutput;
import sys.net.Host;
import sys.net.Socket;
import go.Syntax;
import go.net.Http as GoHttp;

function main() {
    var close = unit.HttpServer.create((p0:go.net.http.ResponseWriter, p1:go.Pointer<go.net.http.Request>) -> {
        p0.write("1");
    }, port);

    Syntax.defer(close);

    testClient(new sys.Http(url));
    testClient(new haxe.Http(url));

    // wrong port
    mustFail(() -> testClient(new sys.Http(url), 8082));
    mustFail(() -> testClient(new sys.Http(url), 8082));
}

function mustFail(f:Void->Void) {
    var failed = try {
        f();
        false;
    }catch(_) {
        true;
    }
    assert(failed == false);
}

function testClient(http:HttpBase, port:Int=port) {
    var socket = new Socket();
    try {
        socket.connect(new Host("localhost"), port);
    }catch(_) {}

    http.onError = msg -> assert(msg != "???");
    var out = new BytesOutput();
    untyped http.customRequest(false, out, socket);
    assert(out.getBytes().toString() == "1");
}

var port = 3000;
var url =  'http://localhost:$port';
#else
function main() {}
#end