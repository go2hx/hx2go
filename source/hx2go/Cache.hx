package hx2go;

import haxe.Rest;
import haxe.io.BytesBuffer;
import haxe.io.Bytes;
import hxb.HxbModule;
import hxb.HxbClassField;
import hxb.HxbArchive;
import hxb.ModuleRef;
import hxb.print.TypedExprPrinter;
import sys.io.File;
import haxe.crypto.Md5;
import haxe.io.Path;
import sys.FileSystem;

/**
    Per-module incremental cache. A module whose key is unchanged since the last
    run skips the whole transform+emit pipeline (its `.go` stays on disk).

    The key has two parts, both position-independent so the frontend's per-run
    HXB non-determinism doesn't cause false misses:

    1. A hash of every HXB chunk EXCEPT the EXD chunk (deferred field-expression
       bodies). EXD is the one chunk the Haxe frontend rewrites non-deterministically
       each run (it shuffles a few source-position varints), so hashing raw bytes
       including EXD reported ~80 modules "changed" every run and cascaded false
       misses to every importer. The other chunks (STR/CLS/CFD/…) are byte-stable
       and carry every signature/type/pool change.

    2. A hash of the field-expression BODIES rendered through `TypedExprPrinter`
       (position-free Haxe source). This is REQUIRED: a change isolated to EXD —
       e.g. swapping one operator `a - b` → `a + b`, same operands and string pool
       — leaves ALL non-EXD chunks byte-identical, so part 1 alone would false-HIT
       and emit stale Go. Printing the bodies catches those edits while ignoring
       the position noise that made raw EXD bytes unusable.

    A module's key also folds in each direct dependency's source key, so a
    dependency's signature change re-keys its dependents (one level; the cascade
    covers transitive deps because each dependent is itself re-keyed).
**/
class Cache {
    final enabled:Bool;
    final outputDirectory:String;
    final cacheKeys:Map<String, Bytes>;
    final cacheSourceKeys:Map<String, Bytes> = [];

    final srcKeyByBytes:Map<String, Bytes>;
    final srcKeyByBytesNext:Map<String, Bytes> = [];

    final resourceSalt:Bytes;
    final configSalt:Bytes;

    final printer:TypedExprPrinter = new TypedExprPrinter();

    var moduleCache = new Map<String, ModuleRef>();

    public function new(enabled:Bool, outputDirectory:String, res:Map<String, Bytes>, configBools:Rest<Bool>) {
        this.enabled = enabled;
        this.outputDirectory = outputDirectory;
        // uncached builds delete the the previous manifest if it exists
        // this is to make sure that the Go code generated is always in sync with the Haxe code cached
        if (!enabled && FileSystem.exists(manifestPath())) {
            FileSystem.deleteFile(manifestPath());
        }
        this.cacheKeys = load();
        this.srcKeyByBytes = loadSrcMemo();
        this.resourceSalt = computeResourceSalt(res);
        this.configSalt = computeConfigSalt(configBools);
    }

    function computeResourceSalt(res:Map<String, Bytes>):Bytes {
        var names = [for (name in res.keys()) name];
        names.sort((a, b) -> a < b ? -1 : (a > b ? 1 : 0));
        var buf = new BytesBuffer();
        for (name in names) {
            buf.addString(name);
            buf.addInt32(0);
            buf.add(hashBytes(res.get(name)));
            buf.addInt32(0);
        }
        return hashBytes(buf.getBytes());
    }

    function computeConfigSalt(configBool:Array<Bool>):Bytes {
        var buf = new BytesBuffer();
        for (b in configBool) {
            buf.addByte(b ? 1 : 0);
        }
        return hashBytes(buf.getBytes());
    }

    // @:no_cache added to main(), prevents cache from working on the Main module
    private function noMainModuleCache(mod:HxbModule) {
        switch mod.types[0] {
            case MClass(c) if (c.path.name == "Main_Fields_"):
                for (s in c.statics) {
                    if (s.name == "main") {
                        for (m in s.meta) {
                            if (m.name == ":no_cache")
                                return true;
                        }
                        break;
                    }
                }
            default:
        }
        return false;
    }

    public function isHit(codegenVersion:String, archive:HxbArchive, mod:HxbModule):Bool {
        if (!enabled) return false;

        var dotPath = mod.dotPath();

        if (dotPath == "Main" && noMainModuleCache(mod))
            return false;

        var key = computeModuleKey(codegenVersion, archive, mod);
        if (bytesEqual(cacheKeys.get(dotPath), key)) {
            return true;
        }
        cacheKeys.set(dotPath, key);
        return false;
    }

    public function keys():Array<String> {
        return [for (dotPath in cacheKeys.keys()) dotPath];
    }

    public function prune(visited:Array<String>):Void {
        if (!enabled) return;
        var keep = new Map<String, Bool>();
        for (dotPath in visited) keep.set(dotPath, true);
        for (dotPath in cacheKeys.keys()) {
            if (!keep.exists(dotPath)) {
                cacheKeys.remove(dotPath);
            }
        }
    }

    public function save():Void {
        if (!enabled) return;
        var buf = new StringBuf();
        for (dotPath in cacheKeys.keys()) {
            buf.add(dotPath);
            buf.add("\t");
            buf.add(cacheKeys.get(dotPath).toHex());
            buf.add("\n");
        }
        File.saveContent(manifestPath(), buf.toString());

        var mbuf = new StringBuf();
        for (bytesHash in srcKeyByBytesNext.keys()) {
            mbuf.add(bytesHash);
            mbuf.add("\t");
            mbuf.add(srcKeyByBytesNext.get(bytesHash).toHex());
            mbuf.add("\n");
        }
        File.saveContent(srcMemoPath(), mbuf.toString());
    }

    function manifestPath():String {
        return Path.join([ outputDirectory, ".hx2go_cache" ]);
    }

    function srcMemoPath():String {
        return Path.join([ outputDirectory, ".hx2go_srcmemo" ]);
    }

    function load():Map<String, Bytes> {
        return loadHexTsv(manifestPath());
    }

    function loadSrcMemo():Map<String, Bytes> {
        return loadHexTsv(srcMemoPath());
    }

    function loadHexTsv(path:String):Map<String, Bytes> {
        var out = new Map<String, Bytes>();
        if (!enabled || !FileSystem.exists(path))
            return out;
        for (line in File.getContent(path).split("\n")) {
            var tab = line.indexOf("\t");
            if (tab < 0) continue;
            try {
                out.set(line.substr(0, tab), Bytes.ofHex(line.substr(tab + 1)));
            } catch (_:Dynamic) {}
        }
        return out;
    }

    function computeModuleKey(codegenVersion:String, archive:HxbArchive, mod:HxbModule):Bytes {
        var seen = new Map<String, Bool>();
        var depKeys:Array<Bytes> = [];
        inline function addDep(depPath:String) {
            if (depPath == mod.dotPath() || seen.exists(depPath)) return;
            seen.set(depPath, true);
            var ref = archive.findModule(depPath, "go");
            if (ref == null) return;
            depKeys.push(depSourceKey(archive, depPath, ref));
        }
        for (imp in mod.imports) {
            addDep(imp.pack.length > 0 ? '${imp.pack.join(".")}.${imp.name}' : imp.name);
        }
        for (depPath in collectDeps(archive, mod)) addDep(depPath);
        depKeys.sort((a, b) -> a.compare(b));

        var buf = new BytesBuffer();
        buf.addString(codegenVersion);
        buf.addInt32(0);
        buf.add(resourceSalt);
        buf.add(configSalt);
        buf.addInt32(0);
        buf.add(ownSourceKey(archive, mod));
        buf.addInt32(0);
        for (k in depKeys) {
            buf.add(k);
            buf.addInt32(0);
        }
        return buf.getBytes();
    }

    function collectDeps(archive:HxbArchive, mod:HxbModule):Array<String> {
        var list:Array<String> = [];
        var visited = new Map<String, Bool>();
        var relations:Array<String> = [];

        inline function getRelations(m:HxbModule) {
            for (type in m.types) {
                switch type {
                    case MClass(c):
                        if (c.superClass != null) relations.push(c.superClass.t.moduleDotPath());
                        for (i in c.interfaces) relations.push(i.t.moduleDotPath());
                    case _:
                }
            }
        }

        getRelations(mod);
        while (relations.length > 0) {
            var depPath = relations.shift();
            if (depPath == mod.dotPath() || visited.exists(depPath)) continue;
            visited.set(depPath, true);
            list.push(depPath);
            var ref = if (moduleCache.exists(depPath)) {
                moduleCache[depPath];
            }else{
                archive.findModule(depPath, "go");
            }
            if (ref == null) continue;
            moduleCache[depPath] = ref;
            getRelations(archive.decode(ref));
        }
        return list;
    }

    function ownSourceKey(archive:HxbArchive, mod:HxbModule):Bytes {
        var dotPath = mod.dotPath();
        var cached = cacheSourceKeys.get(dotPath);
        if (cached != null) return cached;
        var ref = archive.findModule(dotPath, "go");
        var rawBytes = ref == null ? null : archive.getBytes(ref.entryPath);
        var key = sourceKeyFromBytes(dotPath, rawBytes, () -> mod);
        cacheSourceKeys.set(dotPath, key);
        return key;
    }

    function depSourceKey(archive:HxbArchive, depPath:String, ref:ModuleRef):Bytes {
        var cached = cacheSourceKeys.get(depPath);
        if (cached != null) return cached;
        var rawBytes = archive.getBytes(ref.entryPath);
        var key = sourceKeyFromBytes(depPath, rawBytes, () -> archive.decode(ref));
        cacheSourceKeys.set(depPath, key);
        return key;
    }

    function sourceKeyFromBytes(dotPath:String, rawBytes:Null<Bytes>, decodeFn:Void->HxbModule):Bytes {
        if (rawBytes != null) {
            var bytesHash = hashBytes(rawBytes).toHex();
            var memo = srcKeyByBytes.get(bytesHash);
            if (memo != null) {
                srcKeyByBytesNext.set(bytesHash, memo);
                return memo;
            }
            var key = computeModuleSourceKey(decodeFn());
            srcKeyByBytesNext.set(bytesHash, key);
            return key;
        }
        return computeModuleSourceKey(decodeFn());
    }

    function computeModuleSourceKey(mod:HxbModule):Bytes {
        var dotPath = mod.dotPath();
        var cached = cacheSourceKeys.get(dotPath);
        if (cached != null) return cached;

        var buf = new BytesBuffer();
        if (mod.source != null) {
            for (chunk in mod.source.chunks) {
                if (chunk.kind == EXD)
                    continue;
                buf.add(hashBytes(chunk.data));
                buf.addInt32(0);
            }
        }
        // position free body content EXD substitute
        var bodies = new StringBuf();
        for (type in mod.types) {
            switch type {
                case MClass(c):
                    hashFieldBody(bodies, c.constructor);
                    hashFieldBody(bodies, c.init);
                    for (f in c.fields) hashFieldBody(bodies, f);
                    for (f in c.statics) hashFieldBody(bodies, f);
                case _:
            }
        }
        buf.add(hashBytes(Bytes.ofString(bodies.toString())));

        var key = hashBytes(buf.getBytes());
        cacheSourceKeys.set(dotPath, key);
        return key;
    }

    function hashFieldBody(buf:StringBuf, f:Null<HxbClassField>):Void {
        if (f == null || f.expr == null) return;
        buf.add(f.name);
        buf.add("\u0000");
        buf.add(try printer.expr(f.expr.expr) catch (_:Dynamic) "?body");
        buf.add("\u0001");
    }

    inline function hashBytes(b:Bytes):Bytes {
        #if go
        var sum:go.GoArray<go.Byte, 16> = go.crypto.Md5.sum(b.getData());
        return haxe.io.Bytes.ofData(sum.toSlice());
        #else
        return Md5.make(b);
        #end
    }

    static function bytesEqual(a:Null<Bytes>, b:Null<Bytes>):Bool {
        if (a == null || b == null) return a == b;
        return a.compare(b) == 0;
    }
}
