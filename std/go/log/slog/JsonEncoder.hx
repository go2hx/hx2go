package go.log.slog;

@:structInit
@:go.Type({ name: "jsonEncoder", instanceName: "slog.jsonEncoder", imports: ["log/slog"] })
extern class JsonEncoder {

    function new();

}