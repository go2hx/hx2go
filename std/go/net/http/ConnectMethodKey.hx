package go.net.http;

@:structInit
@:go.Type({ name: "connectMethodKey", instanceName: "http.connectMethodKey", imports: ["net/http"] })
extern class ConnectMethodKey {

    function new();

    @:native("String") function string(): (String);

}