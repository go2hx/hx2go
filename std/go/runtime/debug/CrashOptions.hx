package go.runtime.debug;

/**
    CrashOptions provides options that control the formatting of the
    fatal crash message.
**/
@:structInit
@:go.Type({ name: "CrashOptions", instanceName: "debug.CrashOptions", imports: ["runtime/debug"] })
extern class CrashOptions {

    function new();

}