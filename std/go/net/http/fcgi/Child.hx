package go.net.http.fcgi;

@:structInit
@:go.Type({ name: "child", instanceName: "fcgi.child", imports: ["net/http/fcgi"] })
extern class Child {

    function new();

}