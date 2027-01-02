import sys.FileSystem;
import haxe.io.Path;

function main() {
    Sys.setCwd("../../..");

    if (!FileSystem.exists("haxe/.git")) {
        if (FileSystem.exists("haxe")) {
            #if !macro
            go.Os.removeAll("haxe").sure();
            #end
        }
        if (Sys.command("git clone --depth 1 https://github.com/haxefoundation/haxe") != 0)
            throw "Failed to clone haxe repository";
    }
    if (!FileSystem.exists("haxe/.git"))
        throw "haxe/.git not found after clone";

    Sys.setCwd("haxe");
    Sys.command("git checkout development");
    Sys.command("git reset --hard");
    Sys.command("git pull");
    applyPatches("../tests/haxepatches");
    Sys.setCwd("tests/unit");
    // runTestSuite("macro");
    #if threads
    Sys.setCwd("../threads");
    runTestSuite(["build.hxml", "-lib", "hx2go", "--custom-target", "go=bin/go", "-D", "go-no-sourcemaps", "-D", "go-no-line-directives"]);
    #elseif testsys
    Sys.setCwd("../sys");
    runTestSuite(["compile-go.hxml"], false);

    Sys.putEnv("EXISTS", "1");
    Sys.exit(Sys.command(FileSystem.absolutePath("bin/go/sys/main/" + exe("main")), []));
    #else
    runTestSuite(["compile-go.hxml"]);
    #end
}

function applyPatches(dir:String) {
    var patches = [];
    collectPatches(dir, patches);
    patches.sort(Reflect.compare);
    for (patch in patches) {
        var target = patch.substr(dir.length + 1);
        target = target.substr(0, target.length - ".patch".length);
        var p = new sys.io.Process("git", ["checkout", "--", target]);
        Sys.println(p.stderr.readAll());
        var code = p.exitCode();
        p.close();
        if (code != 0 && FileSystem.exists(target))
            FileSystem.deleteFile(target);
        if (Sys.command("git", ["apply", "--check", patch]) != 0)
            throw 'Patch no longer applies (upstream touched these lines): $patch';
        if (Sys.command("git", ["apply", patch]) != 0)
            throw 'Failed to apply patch: $patch';
    }
    Sys.println('applied ${patches.length} patches from $dir');
}

function collectPatches(dir:String, out:Array<String>) {
    if (!FileSystem.exists(dir))
        throw 'patches directory not found: $dir';
    for (entry in FileSystem.readDirectory(dir)) {
        var full = Path.join([dir, entry]);
        if (FileSystem.isDirectory(full)) {
            collectPatches(full, out);
        } else if (StringTools.endsWith(entry, ".patch")) {
            out.push(full);
        }
    }
}


function runCommand(command:String):Bool {
    Sys.println(command);
    return Sys.command(command) == 0;
}

function exe(name:String):String {
    return name + (Sys.systemName() == "Windows" ? ".exe" : "");
}

function runTestSuite(args:Array<String>, run:Bool=true) {
    var defines:Map<String,String> = getDefines();
    for (key => value in defines) {
        if (key.indexOf("target") != -1)
            continue;
        switch key {
            case "eval", "true", "sys", "static", "haxe-ver", "haxe_ver", "haxe", "haxe3", "haxe4", "haxe5", "interp", "go", "hx2go", "go-run", "go_run", "go-build", "go_build", "custom-target", "custom_target", "source-header", "source_header", "dce":
                continue;
        }
        args.push("-D");
        if (value == "1") {
            args.push(key);
        }else{
            args.push(key + "=" + value);
        }
    }
    Sys.println("cwd: " + Sys.getCwd());
    Sys.println("haxe " + args.join(" "));
    var code = Sys.command('haxe', args);
    if (run) {
        if (code == 0) {
            code = Sys.command("go run -C ./bin/go/main \"-gcflags=./...=-e -l\" -race .");
        }
        Sys.exit(code);
    }else if (code != 0) {
        Sys.exit(code);
    }
}

#if macro
macro function getDefines():haxe.macro.Expr.ExprOf<Map<String,String>> {
    return macro $v{haxe.macro.Context.getDefines()};
}
#else
macro function getDefines():haxe.macro.Expr.ExprOf<Map<String,String>>;
#end