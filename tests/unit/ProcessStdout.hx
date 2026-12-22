package unit;

import sys.io.Process;

function main() {
    var p = new Process("haxe", ["--version"]);
    var version = StringTools.trim(p.stdout.readAll().toString());
    assert(version != "");

    var q = new Process("haxe", ["--version"]);
    assert(q.stdout.readLine() == version);

    var r = new Process("haxe", ["--version"]);
    assert(r.exitCode() == 0);
    assert(r.stdout.readLine() == version);
}
