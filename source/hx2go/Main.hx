package hx2go;

import haxe.io.Bytes;
import haxe.io.Path;
import sys.FileSystem;
import hxb.Hxb;
import hxb.HxbModule.HxbImport;
import hxb.HxbArchive;
import sys.io.File;

#if go
import go.Map;
#end

class Main {

    public static function main() {

        var args = Sys.args();
        var root = Sys.getCwd();

        var relativeInput = args[0] ?? "output.hxb";
        var relativeOutput = args[1] ?? ".";
        var mainClass = args[2] ?? "Main";
        var singleFile = (args[3] == "1") ?? false;
        var sourcelineComments = (args[4] == "1") ?? false;
        var resMap:haxe.ds.Map<String, String> = haxe.Unserializer.run(args[5]);
        var res:haxe.ds.Map<String, Bytes> = [];
        for (k => v in resMap) {
            res[k] = File.getBytes(v);
        }

        var times = (args[6] == "1") ?? false;
        var codegenVersion = args[7] ?? "";
        var disableIncrementalCache = (args[8] == "1") ?? false;
        var sourcemaps = (args[9] != null) ? (args[9] == "1") : true;
        var goPackage = args[10] ?? "main";
        var noEntry = args[11] == "1";
        var profileEnabled = args[12] == "1";

        // accept both absolute paths (-D go-bootstrap) and relative paths
        var absoluteOutput = Path.isAbsolute(relativeOutput) ? relativeOutput : Path.join([ root, relativeOutput ]);
        var absoluteInput = Path.isAbsolute(relativeInput) ? relativeInput : Path.join([ root, relativeInput ]);

        exec(absoluteInput, absoluteOutput, mainClass, singleFile, sourcelineComments, res, times, codegenVersion, disableIncrementalCache, sourcemaps, goPackage, noEntry, profileEnabled);
    }

    public static function importToPath(imp: HxbImport): String {
        return imp.pack.length > 0 ? '${imp.pack.join(".")}.${imp.name}' : imp.name;
    }

    public static function exec(input: String, output: String, mainClass: String, singleFile:Bool, sourcelineComments:Bool, res:haxe.ds.Map<String, Bytes>, timesBool:Bool = false, codegenVersion:String = "", disableIncrementalCache:Bool = false, sourcemaps:Bool = true, goPackage:String = "main", noEntry:Bool = false, profileEnabled:Bool = false): Void {
        final start = Sys.time();
        if (!FileSystem.exists(input)) {
            Sys.println("HXB not found: " + input);
            Sys.exit(1);
        }
        
        var stdImport = singleFile ? null : '$goPackage/${Context.STD_PACKAGE}';
        RttiMap.startThreadedBuild(goPackage, stdImport, input, output); // start building the RTTI map in a separate thread

        var times = new hx2go.util.Times(timesBool);

        var closeHxb = times.start("hxb");
        var arc = Hxb.loadArchive(input);
        closeHxb();

        generate(arc, output, mainClass, singleFile, sourcelineComments, res, times, codegenVersion, disableIncrementalCache, sourcemaps, goPackage, noEntry, stdImport, profileEnabled);

        RttiMap.awaitBuild(); // wait for the RTTI map building to finish, write a fallback Go file if time-out occurs

        final end = Sys.time();
        if (timesBool)
            Sys.println('hx2go took ${Std.string(Math.round((end - start) * 100000) / 100)}ms');
    }

    public static function generate(archive: HxbArchive, absoluteOutput: String, mainClass: String, singleFile:Bool, sourcelineComments:Bool, res:haxe.ds.Map<String, Bytes>, times:hx2go.util.Times, codegenVersion:String, disableIncrementalCache:Bool = false, sourcemaps:Bool = true, goPackage:String = "main", noEntry:Bool = false, ?stdImport:String, profileEnabled:Bool = false): Void {
        if (!FileSystem.exists(absoluteOutput)) {
            FileSystem.createDirectory(absoluteOutput);
        }

        var ctx = new hx2go.Context(archive, absoluteOutput, sourcelineComments, times, codegenVersion, disableIncrementalCache, sourcemaps, goPackage, noEntry, stdImport);
        ctx.build(mainClass, singleFile, profileEnabled, res);
        ctx.times.report(Sys.println);
    }

}