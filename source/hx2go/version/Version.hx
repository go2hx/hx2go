package hx2go.version;

import haxe.io.Path;
import sys.FileSystem;
import sys.io.File;
import sys.io.Process;

class Version {
    public static function getVersion(path: String): String {
        var stamped = Path.join([ path, '.repo-version' ]);
        if (FileSystem.exists(stamped)) {
            return StringTools.trim(File.getContent(stamped));
        }

        try {
            var proc = new Process('git', [ '-C', path, 'rev-parse', 'HEAD' ]);
            if (proc.exitCode() != 0) {
                throw 'cannot execute `git rev-parse HEAD` ' + proc.stderr.readAll().toString();
                return '';
            }
            return proc.stdout.readLine();
        } catch (e: Dynamic) {
            // fallback to haxelib version
            if (FileSystem.exists("haxelib.json")) {
                var data = haxe.Json.parse(File.getContent("haxelib.json"));
                return data.version;
            }
            return '';
        }
    }

    public static function stale(path:String, change:Bool=true):Bool {
        #if rebuild
        return true;
        #else
        var v = getVersion(path);
        var versionFile = Path.join([path, "version.txt"]);
        if (!FileSystem.exists(versionFile) || v != File.getContent(versionFile)) {
            if (change) {
                File.saveContent(versionFile, v);
            }
            return true;
        }else{
            return false;
        }
        #end
    }
}