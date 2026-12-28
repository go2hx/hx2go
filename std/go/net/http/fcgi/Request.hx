package go.net.http.fcgi;

@:structInit
@:go.Type({ name: "request", instanceName: "fcgi.request", imports: ["net/http/fcgi"] })
extern class Request {

    function new();

}