package go.haxe;

#if go_profile
import go.Os;
import go.runtime.Pprof;
import go.os.File;
import go.Pointer;

@:keep
@:analyzer(ignore)
class HxProfile {

    static var cpuFile:Null<Pointer<File>> = null;
    static inline var cpuPath = "cpu.pprof";
    static inline var memPath = "mem.pprof";

    public static function start() {
        var res = Os.create(cpuPath).tuple();
        if (res.error == null) {
            cpuFile = res.result;
            Pprof.startCPUProfile(res.result);
        }
    }

    public static function stop() {
        if (cpuFile != null) {
            Pprof.stopCPUProfile();
            cpuFile.close();
            cpuFile = null;
        }
        writeHeap("mem");
        Sys.println("");
        Sys.println("created cpu profile    : " + haxe.io.Path.join([Sys.getCwd(), cpuPath]));
        Sys.println("created memory profile    : " + haxe.io.Path.join([Sys.getCwd(), "mem.pprof"]));
        Sys.println("");
    }

    public static function writeHeap(name:String) {
        var res = Os.create(name + ".pprof").tuple();
        if (res.error == null) {
            Pprof.writeHeapProfile(res.result);
            res.result.close();
        }
    }

}
#else
@:keep
@:analyzer(ignore)
class HxProfile {
    public static function start() {}
    public static function stop() {}
}
#end