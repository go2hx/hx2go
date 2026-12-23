package haxe.http;

import go.net.Conn;
import go.net.http.Transport;
import go.Slice;
import go.context.CancelFunc;
import go.Context;
import go.context.Context as ContextType;
import go.Io;
import go.net.http.Client;
import go.io.Reader;
import go.net.http.Request;
import haxe.exceptions.NotImplementedException;

class HttpGo extends haxe.http.HttpBase {
	public var responseHeaders:Map<String, String>;
    public var req:Request;
    var ctx:ContextType;
    var cancelFunc:CancelFunc;

	public function new(url:String) {
        super(url);
        var tmp = Context.withCancel(Context.background());
        ctx = tmp.ctx;
        cancelFunc = tmp.cancel;
	}

	public function cancel() {
        cancelFunc();
	}

    public function customRequest(post:Bool, api:haxe.io.Output, ?sock:sys.net.Socket, ?method:String) {

		responseAsString = null;
		responseBytes = null;
		responseHeaders = null;

        post = post || postBytes != null || postData != null;

        method = switch method {
            case null: 
                "GET";
            default: 
                post ? "POST" : method;
        }

        var body:Reader = null;


        req = go.net.Http.newRequestWithContext(ctx, method, url, body).sure();
        for (header in headers) {
            req.header.set(header.name, header.value);
        }
        var q = req.URL.query();
		for (p in params) {
            q.add(p.name, p.value);
		}
        req.URL.rawQuery = q.encode();
        var body:Reader = null;


        var transport = new Transport();
    
        if (sock != null) {
            // TODO replace go.Syntax.code here when go.Result as the return type is supported
            var conn:Conn = @:privateAccess sock.conn;
            transport.dialContext = go.Syntax.code("func(ctx context.Context, network, addr string) (net.Conn, error) { return {0}, nil }", conn);
        }

        var client = new Client(transport);


        switch client._do(req) {
            case Ok(r):
                var s = r.statusCode;
                onStatus(s);
                var body = Io.readAll(r.body).sure();
                responseBytes = body;
                api.write(responseBytes);
                responseHeaders = [];
                var m:go.Map<String,Slice<String>> = cast r.header;
                for (name => value in m.keyValueIterator()) {
                    responseHeaders.set(name, value[value.length - 1]);
                }
                if (s >= 200 && s < 400) {
					success(responseBytes);
				} else {
					onError("Http Error #" + s);
				}
            case Err(e):
                onError(e.error());
        }
    }

	public override function request(post = false) {
        var output = new haxe.io.BytesOutput();
        customRequest(post, output, null, null);
	}

    public static function requestUrl(url:String):String {
		var h = new Http(url);
		var r = null;
		h.onData = function(d) {
			r = d;
		}
		h.onError = function(e) {
			throw e;
		}
		h.request(false);
		return r;
	}
}
