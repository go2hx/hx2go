package go.compress.flate;

@:structInit
@:go.Type({ name: "compressor", instanceName: "flate.compressor", imports: ["compress/flate"] })
extern class Compressor {

    function new();

}