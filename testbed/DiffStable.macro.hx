

import haxe.macro.Context;
import sys.io.File;
import sys.FileSystem;
import haxe.macro.Compiler;

function init() {
    var diff = Context.getDefines()["diff"];
    if (diff == null)
        return;

    Compiler.define("go-no-sourcemap");
    Compiler.define("go-no-cache");
    Compiler.define("go-no-bootstrap");

    if (diff == "recursive")
        return;

    Context.onAfterGenerate(() -> {
        var devGoFile = getGoMainContent();
        Sys.command("haxelib install hx2go");
        Sys.command("haxelib dev hx2go");
        var code = Sys.command("haxe testbed.hxml -D diff=recursive");
        if (code != 0)
            throw "command failed";
        // set back hx2go to dev
        Sys.command("haxelib dev hx2go .");

        var stableGoFile = getGoMainContent();
        File.saveContent(devGoMainPath, "//go:build ignore\n\n" + devGoFile);

        Sys.println("");
        Sys.println("dev: " + devGoMainPath);
        Sys.println("stable: " + goMainPath);
    });
}

var goMainPath = "output/testbed/main/Hx_Main.go";
var devGoMainPath = "output/testbed/main/Hx_Main_dev.go";

function getGoMainContent():String {
    return File.getContent(goMainPath);
}