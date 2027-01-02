import sys.FileSystem;
import sys.io.File;
import sys.io.Process;
import haxe.io.Path;

var root = "";


function main() {
    root = Sys.getCwd();
    var externDir = Path.join([root, "hx2go-extern"]);
    var bin = Path.join([externDir, "output", "main", "main"]);
    if (Sys.systemName() == "Windows") bin += ".exe";
    Sys.println("Building hx2go-extern...");
    var oldCwd = Sys.getCwd();
    Sys.setCwd(externDir);
    var code = Sys.command("haxe", ["Compile.hxml"]);
    Sys.setCwd(Path.removeTrailingSlashes(oldCwd));
    if (code != 0) {
        Sys.exit(code);
    }
    
    Sys.putEnv("GOOS", "darwin");
    Sys.putEnv("GOARCH", "arm64");
    // grab Go version from ./std/gen
    var goVersion = StringTools.trim(File.getContent("std/gen").split("\n")[0]);
    Sys.putEnv("GOTOOLCHAIN", goVersion);
    var imps:Array<String> = [];
    getImports(imps, "./output/bootstrap/main");
    getGoImports(imps, "std");
    getImports(imps, Path.join([externDir, "output/main"]));
    File.saveContent("std/gen", [goVersion].concat(imps).join("\n"));
    var args = ["-stdgen", "-moddir", Path.join([root, "std"]), "-genfile", "std/gen", "./std", root];
    trace(bin + " " + args.join(" "));
    Sys.command(bin, args);
}

function runCommand(cmd:String, args:Array<String>):String {
    trace(cmd + " " + args.join(" "));
    var proc = new Process(cmd, args);
    // drain before exit
    var s = proc.stdout.readAll().toString();
    if (proc.exitCode() != 0)
        throw "failed command: " + cmd + " " + args.join(" ");
    proc.close();
    return s;
}



function getImports(imps:Array<String>, path:String) {
    if (!FileSystem.exists(path)) {
        return;
    }
    Sys.setCwd(path);
    getGoImports(imps, ".");
    Sys.setCwd(Path.removeTrailingSlashes(root));
}

function isMetaPattern(goPath:String):Bool {
    return goPath == "std" || goPath == "all" || goPath == "cmd" || goPath.indexOf("...") != -1;
}

function getGoImports(imps:Array<String>, goPath:String) {
    var template = isMetaPattern(goPath) ? '{{.ImportPath}}' : '{{range .Imports}}{{.}}{{"\\n"}}{{end}}';
    for (line in runCommand("go", ["list", "-f", template, goPath]).split("\n")) {
        var imp = StringTools.trim(line);
        if (imp == "" || imps.contains(imp) || imp.split("/").contains("internal")) {
            continue;
        }
        imps.push(imp);
    }
}