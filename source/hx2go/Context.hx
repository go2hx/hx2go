package hx2go;

import haxe.io.Bytes;
import hxb.Typed.HxbVar;
import hxb.HxbModule;
import sys.io.Process;
using StringTools;

import haxe.io.Path;
import sys.FileSystem;
import sys.io.File;
import hxb.Typed.HxbTypedExpr;
import hx2go.util.OutputBuffer;
import hx2go.util.ReservedNames;
import hxb.HxbModuleType;
import hxb.tools.TypedExprTools;
import hxb.TypePath;
import hx2go.util.StringConversions;
import hx2go.normaliser.Normaliser;
import hxb.Typed.HxbModuleTypeRef;
import hxb.HxbArchive;
import hxb.ModuleRef;
import hxb.flags.HxbClassFlag;
import haxe.CallStack;
import hxb.HxbClassField;
import hxb.HxbType;
import hx2go.util.TypeHelper;
import hxb.flags.HxbClassFieldFlag;
import hx2go.util.ExprHelper;
import hxb.Typed.HxbTypedExprDef;
import hx2go.normaliser.Semantics;
import hx2go.passes.RewriteDynamicBinop;
import hx2go.util.ObjectFieldHelper;

// #if go
// import go.Map;
// #end

class Context implements IContext {

    private var types: Map<String, HxbModuleType>;
    private var moduleCache: Map<String, HxbModule> = new Map();
    private var externPackages: Map<String, Bool> = new Map();
    private var archive: HxbArchive;
    private var imports: Map<String, Array<String>>;
    private var outputDirectory: String;
    private var topLevelPackage: String;
    private var passes: Array<ICompilerPass>;
    private var writer: Writer;
    private var contextStack: Array<ContextFrame>;
    private var typesByModule: Map<String, Array<{ type: HxbModuleType, name: String, module: String }>>;
    private var typeQueue: Array<String>;
    private var processList: Array<Process>;
    private var writtenFiles: Map<String, Bool>;
    public var sourcelineComments:Bool = false;
    public var sourcemaps:Bool = true;
    public var times: hx2go.util.Times;

    private var codegenVersion:String;
    private var disableIncrementalCache:Bool = false;
    private var cache:Cache;
    private var classInits: Array<ClassInit> = [];
    private var normalizingTypedefs: Map<String, Bool> = [];
    private var normalizingAbstracts: Array<String> = [];
    private var recursiveAbstracts: Map<String, Bool> = [];
    private var initOrder: Map<String, Int> = [];
    private var noEntry:Bool = false;
    
    public static inline final STD_PACKAGE = "hxstd";
    private var stdImport:Null<String>;
    private var rootModules:Map<String, Bool> = [];
    private var decodedModules:Map<String, HxbModule> = [];
    private var classPaths:Array<String> = [];
    private var tempIds:Map<String, Int> = [];

    public function new(archive: HxbArchive, outputDirectory: String, sourcelineComments:Bool, times:hx2go.util.Times, codegenVersion:String, disableIncrementalCache:Bool, sourcemaps:Bool = true, ?goPackage:String, noEntry:Bool = false, ?stdImport:String, profileEnabled:Bool = false) {
        this.stdImport = stdImport;
        this.sourcelineComments = sourcelineComments;
        this.sourcemaps = sourcemaps;
        this.times = times;
        this.types = new Map();
        this.imports = new Map();
        this.outputDirectory = outputDirectory;
        this.topLevelPackage = goPackage ?? Path.normalize(outputDirectory).split("/").pop();
        this.noEntry = noEntry;
        this.passes = createPasses();
        this.writer = new Writer(this);
        this.contextStack = [];
        this.processList = [];
        this.writtenFiles = new Map();
        this.archive = archive;
        this.codegenVersion = codegenVersion;
        this.disableIncrementalCache = disableIncrementalCache;
    }

    private function createPasses(): Array<ICompilerPass> {
        return [
            new hx2go.passes.FieldAccessGeneric(this), // TODO: c1
            new hx2go.passes.DefaultArgs(this),
            new hx2go.passes.FunctionCompare(this),
            new hx2go.passes.TypeNormaliserCallReturn(this),
            new hx2go.passes.RewriteSyntaxCode(this),
            new hx2go.passes.RewritePointerAddressOf(this),
            new hx2go.passes.RewriteArrayLength(this),
            new hx2go.passes.RewriteStringFromCharCode(this),
            new hx2go.passes.RewriteGoUIntNegativeConst(this),
            new hx2go.passes.TypeNormaliserCall(this), // TODO: c2
            new hx2go.passes.TypeNormaliserNew(this),
            new hx2go.passes.NullableCompare(this),
            new hx2go.passes.NullableConst(this),
            new hx2go.passes.NullableFieldAccess(this),
            new hx2go.passes.NullableIndex(this),
            new hx2go.passes.NullableCall(this),
            new hx2go.passes.CastInstToClass(this),
            new hx2go.passes.CastInstToEnum(this),
            new hx2go.passes.RewriteDynamicCall(this),
            new hx2go.passes.RewriteDynamicUnop(this),
            new hx2go.passes.RewriteDynamicBinop(this),
            new hx2go.passes.FieldAccessDynamicSet(this),
            new hx2go.passes.FieldAccessDynamicGet(this),
            new hx2go.passes.TypeNormaliserUnop(this),
            new hx2go.passes.TypeNormaliserBinop(this),
            new hx2go.passes.DynamicInstFunctionAssign(this),
            new hx2go.passes.TypeNormaliserVar(this),
            new hx2go.passes.RewriteSyntaxTypeSwitch(this),
            new hx2go.passes.TypeNormaliserReturn(this),
            new hx2go.passes.TypeNormaliserArray(this),
            new hx2go.passes.TypeNormaliserObject(this),
            new hx2go.passes.TypeNormaliserIf(this),
            new hx2go.passes.TypeNormaliserSwitch(this),
            new hx2go.passes.RewriteTupleCreation(this),
            new hx2go.passes.SuperCtor(this),
            new hx2go.passes.CallCastClosure(this),
            new hx2go.passes.CastClosure(this),
            new hx2go.passes.CastSafe(this),
            new hx2go.passes.CastNullableTo(this),
            new hx2go.passes.CastNullableFrom(this),
            new hx2go.passes.CastString(this),
            new hx2go.passes.CastClass(this),
            new hx2go.passes.CastPointerInterface(this),
            new hx2go.passes.SwitchDefault(this),
            new hx2go.passes.RewriteThrow(this),
            new hx2go.passes.FloatMod(this),
            new hx2go.passes.ArrayAccess(this),
            new hx2go.passes.ArrayAccessDynamicSet(this),
            new hx2go.passes.ArrayAccessDynamicGet(this),
            new hx2go.passes.FieldAccessSuper(this),
            new hx2go.passes.CastDynamicFrom(this),
            new hx2go.passes.RewriteTupleAssign(this),
            new hx2go.passes.RewriteResultAssign(this),
            new hx2go.passes.RewriteResultSwitch(this),
            new hx2go.passes.RewriteResultSwitchParam(this),
            new hx2go.passes.RewriteMethodAssign(this),
            new hx2go.passes.FieldAccessExtern(this),
            new hx2go.passes.FieldAccessInstance(this),
            new hx2go.passes.InterfaceDynamic(this),
            new hx2go.passes.InterfaceCompare(this),
            new hx2go.passes.RewriteAbstractThis(this),
            new hx2go.passes.RewriteGoBuiltinCreation(this),
            new hx2go.passes.RewriteStringMethod(this),
            new hx2go.passes.RewriteStringLength(this),
            new hx2go.passes.RewriteSyntaxSelect(this),
            new hx2go.passes.RewriteSyntaxDefer(this),
            new hx2go.passes.RewriteSyntaxGo(this),
            new hx2go.passes.RewriteArrayCreation(this),
            new hx2go.passes.RewriteStringCreation(this),
            new hx2go.passes.RewritePointerCastFrom(this),
            new hx2go.passes.RewritePointerCastTo(this),
            new hx2go.passes.CoerceDynamicInt(this),
            new hx2go.passes.OptimiseEnumParameter(this),
            new hx2go.passes.FieldAccessArrayClosure(this),
            new hx2go.passes.FieldAccessArrayOrString(this),
            new hx2go.passes.RewriteStringAdd(this),
//            new hx2go.passes.ResolveVarDecl(this),
//            new hx2go.passes.ResolveCast(this),
        ];
    }

    public function goType(t: HxbType): String {
        return writer.types.writeHxbType(t).toString();
    }

    public function goModuleType(tp: TypePath, params: Array<HxbType>): String {
        return writer.types.writeModuleType(tp, params);
    }

    public function isGenericTemplate(def: hxb.HxbModuleType.HxbClass): Bool {
        if (!def.kind.match(KGeneric)) 
            return false;

        if (Lambda.exists(def.params, p -> Lambda.exists(p.meta, m -> m.name == ":const"))) 
            return true;

        if (Lambda.exists(def.params, p -> Lambda.exists(p.constraints, c -> c.match(TAbstract({ name: "Constructible", pack: ["haxe"] }, _)))))
            return true;

        return false;
    }

    public function buildType(t: HxbModuleType, ref: ModuleRef): Void {
        var infos = switch t {
            case MClass(def): {
                path: def.path,
                meta: def.meta
            };

            case MTypedef(def): {
                path: def.path,
                meta: def.meta
            };

            case MEnum(def): {
                path: def.path,
                meta: def.meta
            };

            case MAbstract(def): {
                path: def.path,
                meta: def.meta
            };

            case _: return;
        }

        for (imp in ObjectFieldHelper.readGoType(infos.meta)?.imports ?? []) {
            externPackages.set(imp.split("/").pop(), true);
        }

        switch t {
            case MClass(def) if (def.flags & HxbClassFlag.CExtern == 0):
                classInits.push(new ClassInit(StringConversions.typePathClassVTableName(def.path), classInits.length, def));

            case _: null;
        }

        var modulePath = ref.dotPath();
        var typePath = infos.path.dotPath() == ref.dotPath() ? ref.dotPath() : ref.dotPath() + '.' + infos.path.name;

        if (!typesByModule.exists(modulePath)) {
            typesByModule.set(modulePath, []);
        }

        typesByModule[modulePath].push({ type: t, name: infos.path.name, module: modulePath });
        if (!typeQueue.contains(modulePath)) typeQueue.push(modulePath);
        types.set(typePath, t);
    }
    public var res:haxe.ds.Map<String, Bytes> = [];
    public function build(mainClass: String, singleFile:Bool, profileEnabled:Bool, res:haxe.ds.Map<String, Bytes>): Void {
        typesByModule = new Map();
        typeQueue = [];
        this.res = res;

        initOrder = [];
        final orderBytes: Null<Bytes> = res['__hx2go_init_order__'];
        if (orderBytes != null) {
            final lines: Array<String> = orderBytes.toString().split('\n');
            for (i in 0...lines.length) initOrder.set(lines[i], i);
            res.remove('__hx2go_init_order__');
        }
        final classPathBytes: Null<Bytes> = res['__hx2go_class_paths__'];
        if (classPathBytes != null) {
            classPaths = classPathBytes.toString().split('\n');
            res.remove('__hx2go_class_paths__');
        }


        this.cache = new Cache(!singleFile && codegenVersion != "" && !disableIncrementalCache, outputDirectory, res, sourcemaps, sourcelineComments, profileEnabled);

        var mainPath = StringConversions.pathToLossyTypePath(mainClass);
        if (stdImport != null) findRootModules(mainPath.moduleDotPath());

        var mod = resolveModule(mainPath);
        var cls = mod.classes();
        for (cl in cls) {
            if (cl.path.name.endsWith("_Fields_")) {
                mainClass = cl.path.dotPath();
                break;
            }
        }

        var profileType: TypePath = { name: "HxProfile", moduleName: "HxProfile", pack: ["go", "haxe"] };
        resolve(profileType);


        for (name in ["HxClass", "HxDynamic", "HxEnum", "HxEnumValue", "HxString"]) {
            resolve({ name: name, moduleName: name, pack: ["go", "haxe"] });
        }
        resolve({ name: "Exception", moduleName: "Exception", pack: ["haxe"] });

        var loopType: TypePath = { name: "EventLoop", moduleName: "EventLoop", pack: ["haxe"] };
        var hasLoop = resolve(loopType) != null;

        var buf = new OutputBuffer();
        var importList:Array<String> = [];

        while (typeQueue.length != 0) {
            var module = typesByModule[typeQueue.pop()];
            if (module.length == 0) {
                continue;
            }

            var file = new OutputBuffer();
            var header = new OutputBuffer();

            var path = module[0].module;

            var hasWrittenSomething = false;
            var closeEmit = times.start("emit");
            writer.types.arrayElemTypes.clear();

            writer.classes.externValues = [];
            var old = writer.types.importTarget;
            writer.types.importTarget = path;

            for (entry in module) {
                var localBuf = writer.types.writeModuleTypeDecl(entry.type);

                if (!localBuf.isEmpty()) {
                    hasWrittenSomething = true;
                }

                file.addBufferInline(localBuf);
            }

            file.addBufferInline(writer.classes.writeExternInits());
            writer.types.importTarget = old;

            file.addBufferInline(writer.types.takeArrayInit());
            closeEmit();

            var imports = imports.exists(path) ? imports[path] : [];

            if (imports.length > 0) {
                header.add("");
            }

            for (imp in imports) {
                ReservedNames.reserve(imp);
                if (singleFile) {
                    if (!importList.contains(imp))
                        importList.push(imp);
                }else{
                    header.add('import "$imp"');
                }
            }

            if (!hasWrittenSomething) continue;
            else header.add(file.toString());

            if (singleFile) {
                buf.add(header.toString());
            }else{
                var isStd = isStdModule(path);
                writeFile(moduleDirectory(path), StringConversions.stringPathGetFileName(path), packageHeader(isStd) + header.toString() + packageHxStdFooter(isStd));
            }
        }

        if (!singleFile) {
            buf.add(packageHeader(false));
        }
        buf.add('');
        var profileStart = StringConversions.typePathStaticFieldName("start", profileType);
        var profileStop = StringConversions.typePathStaticFieldName("stop", profileType);
        if (!noEntry) {
            buf.add('func main() {');
            buf.add('Hx_Boot()', 1);
            // profileStart must run after Hx_Boot, whose class inits reset HxProfile's static state
            if (profileEnabled)
                buf.add('$profileStart()', 1);
            buf.add('${StringConversions.typePathStaticFieldName("main", StringConversions.pathToLossyTypePath(mainClass))}()', 1);
            buf.add('Hx_Loop()', 1);
            if (profileEnabled)
                buf.add('$profileStop()', 1);
            buf.add('}');
        } else {
            buf.add('func init() {');
            buf.add('Hx_Boot()', 1);
            buf.add('}');
        }

        for (ci in classInits) {
            ci.order = initOrder[ci.def.path.dotPath()] ?? 9999999;
        }

        classInits.sort((a, b) -> a.order != b.order ? (a.order < b.order ? -1 : 1) : a.index - b.index);

        buf.add('func Hx_Boot() {');
        for (ci in classInits) if (!isGenericTemplate(ci.def)) buf.add('Hx_ClassInit_${ci.name}()', 1);
        for (ci in classInits) if (!isGenericTemplate(ci.def)) buf.add('Hx_StaticInit_${ci.name}()', 1);
        buf.add('}');

        buf.add('func Hx_Loop() {');
        if (hasLoop) {
            buf.add('Hx_Field_haxe_eventloop_get_main().Hx_Field_loop()', 1); // prolly want to use EntryPoint, but it doesn't get included... sooo?
        }
        buf.add('}');

        var prefix = new OutputBuffer();
        if (singleFile) {
            prefix.add('package ${topLevelPackage}');
            prefix.add('');
            prefix.add('import (');
            for (imp in importList) {
                prefix.add('  "$imp"');
            }
            prefix.add(')');
        }

        writeFile("", "Main", prefix + buf.toString() + (singleFile ? "" : packageHxStdFooter(false)));

        var closeFinalize = times.start("finalize");
        var closePrune = times.start("finalize.cache.prune");
        cache.prune([for (m in moduleCache.keys()) m]);
        closePrune();
        var closeStale = times.start("finalize.removeStaleFiles");
        removeStaleFiles();
        closeStale();
        var closeSave = times.start("finalize.cache.save");
        cache.save();
        closeSave();

        var closeRuntime = times.start("finalize.copyRuntime");
        copyRuntime();
        closeRuntime();
        closeFinalize();

        var closeFmt = times.start("gofmt");
        Sys.command('gofmt -w $outputDirectory');

        var closeDeps = times.start("go get");
        installGoDeps(imports);
        closeDeps();
        
        closeFmt();
    }

    function installGoDeps(imports:Map<String, Array<String>>) {
        final previousCwd = Sys.getCwd();
        Sys.setCwd(outputDirectory);

        var seen: Map<String, Bool> = new Map();
        var deps: Array<String> = [];
        for (moduleDeps in imports) {
            for (dep in moduleDeps) {
                if (dep.contains(".") && !seen.exists(dep)) {
                    seen.set(dep, true);
                    deps.push(dep);
                }
            }
        }

        if (deps.length > 0) {
            deps.sort((a, b) -> a < b ? -1 : (a > b ? 1 : 0));
            var libCache = deps.join("\n");
            var libCachePath = ".hx2go_deps";
            var haveModule = FileSystem.exists("go.mod") && FileSystem.exists("go.sum");
            var prev = FileSystem.exists(libCachePath) ? File.getContent(libCachePath) : null;
            if (!(haveModule && prev == libCache)) {
                var args = ["list", "-mod=mod", "-f", "{{if false}}{{end}}", "./..."].concat(deps);
                var code = Sys.command("go", args);
                if (code != 0) {
                    Sys.println("command failed: go " + args.join(" "));
                } else {
                    File.saveContent(libCachePath, libCache);
                }
            }
        }

        Sys.setCwd(Path.removeTrailingSlashes(previousCwd));
    }

    public function omitVTable(cls: HxbClass): Bool {
        return false;
    }

    public function resolve(tp: TypePath): HxbModuleType {
        if (types.exists(tp.dotPath())) {
            return types[tp.dotPath()];
        }

        var mod = resolveModule(tp);
        if (mod == null) {
            return null;
        }

        return types[tp.dotPath()];
    }

    public function resolvedInstanceName(tp: TypePath): String {
        var mt = resolve(tp);
        return StringConversions.typePathClassInstanceName(mt == null ? tp : StringConversions.moduleTypeGetTypePath(mt));
    }

    public function resolveModule(tp: TypePath): Null<HxbModule> {
        var res = archive.findModule(tp.moduleDotPath(), "go");
        if (res == null) return null;

        var key = res.dotPath();
        if (moduleCache.exists(key)) {
            return moduleCache[key];
        }

        var closeArcDecode = times.start("archive.decode");
        var mod = decodedModules[key] ?? archive.decode(res);
        closeArcDecode();
        moduleCache.set(key, mod);

        var closeDecode = times.start("decode");
        for (type in mod.types) buildType(type, res);
        closeDecode();

        var closeRefs = times.start("resolveRefs");
        resolveModuleRefs(mod);
        closeRefs();

        var hit = false;
        if (!disableIncrementalCache) {
            var closeHit = times.start("cache.isHit");
            hit = cache.isHit('$codegenVersion ${moduleDirectory(key)}', archive, mod);
            closeHit();
        }
        if (hit) {
            for (type in mod.types) normalizeSignatures(type, key);
            typesByModule.set(key, []);
            return mod;
        }

        var closeTransform = times.start("transform");

        
        var rootsByType = [for (type in mod.types) normalizeSignatures(type, key)];
        for (i in 0...mod.types.length) {
            if (rootsByType[i] != null) transformBodies(mod.types[i], key, rootsByType[i]);
        }
        closeTransform();

        return mod;
    }

    // resolve a module's external type references so it's reachable for the module graph
    private function resolveModuleRefs(mod: HxbModule): Void {
        inline function resolveAll(refs: Array<TypePath>) {
            for (ref in refs) {
                resolve(ref);
            }
        }
        resolveAll(mod.classRefs);
        resolveAll(mod.enumRefs);
        resolveAll(mod.abstractRefs);
        resolveAll(mod.typedefRefs);
    }

    private function writeFile(directory: String, fileName: String, content: String): Void {
        var closeWrite = times.start("writeFile");
        var fullPath = Path.join([ outputDirectory, directory, '$fileName.go' ]);
        ensureDirectory(Path.directory(fullPath));

        writtenFiles.set(Path.normalize(fullPath), true);
        File.saveContent(fullPath, sourcemaps ? resetLineDirectives(fullPath, content) : content);
        closeWrite();
    }

    private function resetLineDirectives(fullPath: String, content: String): String {
        if (content.indexOf('/*line ') < 0) {
            return content;
        }

        var goPath = Path.normalize(FileSystem.absolutePath(fullPath));
        var out: Array<String> = [];
        var mapped = false;
        var inRaw = false;

        for (line in content.split('\n')) {
            if (mapped && !inRaw && isTopLevelDecl(line)) {
                out.push('//line $goPath:${out.length + 2}');
                mapped = false;
            }

            out.push(line);

            if (line.indexOf('/*line ') >= 0) mapped = true;
            if (line.split('`').length % 2 == 0) inRaw = !inRaw;
        }

        return out.join('\n');
    }

    private static function isTopLevelDecl(line: String): Bool {
        return StringTools.startsWith(line, 'func ')
        || StringTools.startsWith(line, 'type ')
        || StringTools.startsWith(line, 'var ')
        || StringTools.startsWith(line, 'const ');
    }

    private function removeStaleFiles(): Void {
        if (!FileSystem.exists(outputDirectory)) {
            return;
        }

        for (key in cache.keys()) {
            var fileName = StringConversions.stringPathGetFileName(key);
            var kept = Path.normalize(Path.join([ outputDirectory, moduleDirectory(key), '$fileName.go' ]));
            writtenFiles.set(kept, true);
        }

        for (directory in ["", STD_PACKAGE]) {
            var root = Path.join([ outputDirectory, directory ]);
            if (!FileSystem.exists(root)) 
                continue;
            
            for (entry in FileSystem.readDirectory(root)) {
                if (!entry.endsWith(".go")) continue;
                if (directory == "" && !entry.startsWith("Hx_") && entry != "Main.go") {
                    continue;
                }

                var fullPath = Path.normalize(Path.join([ root, entry ]));
                if (writtenFiles.exists(fullPath) || FileSystem.isDirectory(fullPath)) {
                    continue;
                }

                FileSystem.deleteFile(fullPath);
            }
        }
    }

    private function ensureDirectory(path: String): Void {
        if (path == null || path == "") return;

        var norm = Path.normalize(path);
        var parts = norm.split("/");
        var full = [];

        for (part in parts) {
            full.push(part);

            var p = full.join("/");
            // if path is absolute prevent an empty directory from trying to be created
            if (p == "") {
                continue;
            }
            if (!FileSystem.exists(p)) {
                FileSystem.createDirectory(p);
            }
        }
    }

    public function submitNode(child: HxbTypedExpr, recursive: Bool = false, passOffset: Int = 0): Void {
        if (child == null || contextStack.length == 0) return;
        prepass(child);

        var frame = contextStack[contextStack.length - 1];
        var startIndex = frame.currentPassIndex < 0 ? 0 : frame.currentPassIndex + passOffset;

        var enqueue = (node: HxbTypedExpr) -> {
            if (node?.expr == null) {
                return;
            }

            for (i in startIndex...frame.passes.length) {
                var p = frame.passes[i];
                if (p.match(node)) {
                    frame.pending[p].push(node);
                }
            }
        };

        if (recursive) {
            var walk: HxbTypedExpr -> Void = null;
            walk = node -> {
                if (node == null) return;
                enqueue(node);
                TypedExprTools.iter(node, walk);
            };
            walk(child);
        } else {
            enqueue(child);
        }
    }

    public function desubmitNode(child: HxbTypedExpr, recursive: Bool = false): Void {
        if (child == null || contextStack.length == 0) return;

        var frame = contextStack[contextStack.length - 1];
        var startIndex = frame.currentPassIndex < 0 ? 0 : frame.currentPassIndex;

        var dequeue = (node: HxbTypedExpr) -> {
            for (i in startIndex...frame.passes.length) {
                var queue = frame.pending[frame.passes[i]];
                var idx = queue.indexOf(node);

                while (idx != -1) {
                    queue.splice(idx, 1);
                    idx = queue.indexOf(node);
                }
            }
        };

        if (recursive) {
            var walk: HxbTypedExpr -> Void = null;
            walk = node -> {
                if (node == null) return;
                dequeue(node);
                TypedExprTools.iter(node, walk);
            };
            walk(child);
        } else {
            dequeue(child);
        }
    }

    public function normalize(t: HxbType): HxbType {
        return switch (t) {
            case TAbstract({ name: "Null", pack: [], moduleName: mName }, [inner]):
                var n = normalize(inner);
                // Null<Null<T> -> Null<T>
                if (n.match(TAbstract({name: "Null", pack: []}, _))) {
                    return n;
                }
                switch n {
                    case TInst(c, _):
                        var m = resolve(c);
                        switch m {
                            case MTypedef(_.meta => meta), MClass(_.meta => meta):
                                if (meta.filter(m -> m.name == ":go.Type").length > 0) {
                                    return TAbstract({ name: "Null", moduleName: mName, pack: [] }, [n]);
                                }
                            default:
                        }
                    default:
                }

                if (Semantics.canBypassNull(this, n)) {
                    n;
                }else{
                    switch (n) {
                        case TDynamicAny | TDynamic(_):
                            TDynamicAny;
                        case _:
                            TAbstract({ name: "Null", moduleName: mName, pack: [] }, [n]);
                    }
                }

            case TTypeParam(_) | TUnboundTypeParam(_) | TAnon(_):
                TDynamicAny;

            case TInst(path, params):
                TInst(path, params.map(normalize));

            case TType(path, [TAnon(anon)]) if (path.dotPath() == "go.Tuple"):
                TType(path, [ TAnon(new HxbAnon(AClosed, anon.fields.map(f -> {
                    var v = f.shallowCopy();
                    v.type = normalize(f.type);
                    v;
                }) )) ]);

            case TType(path, params):
                var key = path.dotPath();
                if (normalizingTypedefs.exists(key)) {
                    return t;
                }

                normalizingTypedefs.set(key, true);
                var fwd = TypeHelper.followToDef(this, t, true);
                var fwdNorm = normalize(fwd);
                normalizingTypedefs.remove(key);

                if (fwdNorm.match(TDynamic(_) | TDynamicAny)) {
                    TDynamicAny;
                } else if (fwdNorm.match(TInst({ name: "Array", pack: [] }, [TDynamic(_) | TDynamicAny]) | TAbstract({ name: "Vector", pack: ["haxe", "ds"] } | { name: "Null", pack: [] }, _))) {
                    fwdNorm;
                } else {
                    TType(path, params.map(normalize));
                }

            case TAbstract({ name: "Coroutine", pack: ["haxe", "coro"] }, [inner]):
                switch TypeHelper.follow(this, inner, false) {
                    case TFun(args, ret): normalize(TypeHelper.expandCoroutine(args, ret));
                    case _: TDynamicAny;
                }

            case TAbstract(path, params):
                var mt = resolve(path);
                if (mt == null) {
                    return TAbstract(path, params.map(normalize));
                }

                switch mt {
                    case MAbstract({ meta: meta }) if (meta.filter(m -> m.name == ':coreApi' || m.name == ':coreType' || m.name == ":go.AbstractNoGenericErasure").length != 0): t;
                    case MAbstract({ isExtern: true, meta: meta }) if (path.pack[0] == "go" || meta.filter(m -> m.name == ":go.Type").length != 0): t;
                    case MAbstract({ underlyingThis: TAbstract(uPath, _) }) if (TypeHelper.comparePath(path, uPath)): TAbstract(path, params.map(normalize));
                    case MAbstract(a):
                        var key = path.dotPath();
                        if (recursiveAbstracts.exists(key)) {
                            return TDynamicAny;
                        }
                        var cycleStart = normalizingAbstracts.indexOf(key);
                        if (cycleStart != -1) {
                            for (i in cycleStart...normalizingAbstracts.length) {
                                recursiveAbstracts.set(normalizingAbstracts[i], true);
                            }
                            return TDynamicAny;
                        }
                        normalizingAbstracts.push(key);
                        var underlying = normalize(a.underlyingThis);
                        normalizingAbstracts.pop();
                        recursiveAbstracts.exists(key) ? TDynamicAny : underlying;
                    case _: TAbstract(path, params.map(normalize));
                }

            case TFun(args, ret):
                TFun(args.map(a -> new HxbFunArg(
                    a.name == "_" ? "" : ReservedNames.sanitise(a.name),
                    a.opt,
                    normalize(a.t)
                )), normalize(ret));

            case _:
                t;
        }
    }

    private function prepass(expr: HxbTypedExpr): Void {
        if (expr.t != null) {
            expr.t = normalize(expr.t);
        }

        var codeArgs = switch expr.expr {
            case TCall({ expr: TField(_, FStatic({ name: 'Syntax', pack: ['go'] }, { name: 'code' })) }, args): args;
            case _: [];
        };
        var codeTypes = [for (a in codeArgs) a.t == null ? null : normalize(a.t)];

        TypedExprTools.iter(expr, prepass);

        for (i => a in codeArgs) {
            var t = codeTypes[i];
            if (t != null && a.t != null && a.t.match(TDynamic(_) | TDynamicAny) && goType(t) != 'any') {
                var o = ExprHelper.createCast(a, t);
                a.expr = o.expr;
                a.t = o.t;
            }

            if (a.expr.match(TConst(TNull)) && !Semantics.isNullableType(this, expr.t) && TypeHelper.compare(Semantics.getNullableType(this, a.t), expr.t)) {
                a.t = expr.t;
            }
        }

        switch expr.expr {
            case TField(e, _) | TCast(e, _) if (e.t != null && Semantics.isNullableType(this, e.t) && e.expr.match(TCast({ t: TAbstract({ name: 'Pointer', pack: ['go'] }, _) | TAbstract({ name: 'Null', pack: [] }, [TAbstract({ name: 'Pointer', pack: ['go'] }, _)]) }, _))):
                e.t = Semantics.getNullableType(this, e.t);

            case TField(e, FAnon(fa)) if (e.t.match(TType({ name: 'Tuple', pack: ['go'] }, _))): {
                // we don't want to do anything.
            }

            case TField({ t: t }, FAnon(fa)) if (t.match(TType(_)) && TypeHelper.followToDef(this, t, true).match(TInst(_))): {
                // we don't want to do anything.
            }

            case TField(e, FAnon(fa)): {
                expr.expr = TField(e, FDynamic(fa.name));
                expr.t = TDynamicAny;
            }

            case TField(e, FInstance(_, _, fa)) if (e.t != null && e.t.match(TDynamic(_) | TDynamicAny)): {
                expr.expr = TField(e, FDynamic(fa.name));
                expr.t = TDynamicAny;
            }

            case TField(e, FInstance(_, _, fa)) if (e.t != null && switch e.t {
                case TInst(tp, _): switch resolve(tp) {
                    case MClass(c): (c.flags & HxbClassFlag.CInterface != 0) && !expr.t.match(TFun(_)) && fa.name != "VTable";
                    case _: false;
                };

                case _: false;
            }): {
                expr.expr = TField(ExprHelper.createUntyped("({0}).VTable", [e]), FDynamic(fa.name));
                expr.t = TDynamicAny;
            }

            case TField(e, FDynamic(_)): {
                expr.t = TDynamicAny;
            }

            case TVar(v, _) | TLocal(v):
                v.name = ReservedNames.sanitise(v.name);
                if (v.type != null) {
                    v.type = normalize(v.type);
                }

                if (expr.expr.match(TLocal(_)) && expr.t != null && Semantics.isNullableType(this, v.type) && !Semantics.isNullableType(this, expr.t)) {
                    expr.t = v.type;
                }

                switch [expr.expr, v.type, expr.t] {
                    case [TLocal(_), TInst(_), TInst(_)] if (goType(v.type) != goType(expr.t)):
                        expr.expr = TCast(new HxbTypedExpr(TLocal(v), v.type, expr.pos), null);

                    case _:
                }

            case TConst(TThis) if (expr.t == null || expr.t.match(TMono(_))): // 'this' can apparently be TMono... kinda stupid...
                var frame = contextStack[contextStack.length - 1];
                switch frame?.type {
                    case MClass(cls):
                        var pack = frame.moduleKey.split('.');
                        var moduleName = pack.pop();
                        expr.t = TInst(new TypePath(pack, moduleName, cls.path.name), []);

                    case _:
                }

            case TParenthesis(e):
                expr.t = e.t; // update paren type

            case TCall(e, _) if (e.t != null && e.t.match(TDynamic(_) | TDynamicAny)):
                expr.t = TDynamicAny;

            case TArray(e, _) if (e.t != null && e.t.match(TInst({ name: "Array", pack: [] }, [_]))):
                expr.t = switch e.t {
                    case TInst(_, [el]): el.match(TDynamic(_)) ? TDynamicAny : el;
                    case _: expr.t;
                }

            case TFunction(f):
                f.t = normalize(f.t);
                for (a in f.args) {
                    a.v.type = normalize(a.v.type);
                } // prepass is already done on a.value.t

            case TMeta(_, e):
                expr.expr = e.expr;
                expr.t = e.t;

            case TBinop(OpAssign, _, _):
                // skip

            case TBinop(op, left, right) if (left.t != null && right.t != null && (left.t.match(TDynamic(_) | TDynamicAny) || right.t.match(TDynamic(_) | TDynamicAny))):
                expr.t = RewriteDynamicBinop.returnsBool(op) ? TBool : TDynamicAny;

            case _: null;
        }
    }

    var enumClassIndex = MClass(null).getIndex();

    private function normalizeSignatures(type: HxbModuleType, moduleKey: String): Null<Array<HxbClassField>> {
        if (type.getIndex() != enumClassIndex) {
            return null;
        }

        var roots: Array<HxbClassField> = [];
        var baseInstFields: Map<String, HxbClassField> = new Map();

        switch type {
            case MClass(def):
                roots = roots.concat(def.fields);
                roots = roots.concat(def.statics);
                roots = roots.filter(f -> f.flags & HxbClassFieldFlag.CfExtern == 0);

                if (def.flags & HxbClassFlag.CExtern != 0) {
                    return null;
                }

                if (def.constructor?.expr != null) {
                    roots.push(def.constructor);
                }

                if (def.init?.expr != null) {
                    roots.push(def.init);
                }

                for (f in def.fields.concat(def.statics)) {
                    var needsCoerce = switch f.type {
                        case TType(_): true;
                        case TAbstract({ pack: ['haxe', 'ds'], name: 'Map' }, _): true;
                        case TAbstract({name:"Null", pack:[]}, [_]): true;
                        case _: false;
                    };
                    if (f.kind.match(KVar(_)) && f.expr?.expr != null && needsCoerce) {
                        f.expr.expr = ExprHelper.createCast(f.expr.expr, f.type);
                    }
                }

                var queue: Array<HxbClass> = [def];

                while (queue.length > 0) {
                    var curr = queue.pop();

                    for (f in curr.fields) {
                        baseInstFields.set(f.name, f);
                    }

                    for (iface in curr.interfaces) {
                        var m = resolve(iface.t);
                        if (m == null) {
                            continue;
                        }

                        switch m {
                            case MClass(x): queue.push(x);
                            case _: continue;
                        }
                    }

                    if (curr.superClass == null) {
                        continue;
                    }

                    var m = resolve(curr.superClass.t);
                    if (m == null) {
                        continue;
                    }

                    switch m {
                        case MClass(x): queue.push(x);
                        case _: continue;
                    }
                }

            case _: null;
        }

        var old = writer.types.importTarget;
        writer.types.importTarget = moduleKey;

        for (f in roots) {
            f.type = lowerCoroutineField(f);

            switch [f.type, f.expr?.expr?.expr] {
                case [TFun(fArgs, _), TFunction(tf)] if (f.kind.match(KMethod(_)) && fArgs.length == tf.args.length):
                    f.type = TFun([for (i in 0...fArgs.length) {
                        name: f.name == "new" ? argName(tf.args[i].v) : fArgs[i].name,
                        opt: fArgs[i].opt,
                        t: tf.args[i].v.type
                    }], tf.t);
                case _:
            }

            if (baseInstFields.exists(f.name)) {
                var base = baseInstFields.get(f.name);
                var baseType = lowerCoroutineField(base);
                var assign: Array<HxbTypedExpr> = [];
                var paramVars: Array<HxbVar> = [];
                var args: Array<HxbFunArg> = [];

                if (!TypeHelper.compare(baseType, f.type)) {
                    f.type = switch [f.type, baseType] {
                        case [
                        TFun(f_args, f_ret),
                        TFun(b_args, b_ret)
                        ]: {
                            for (idx in 0...b_args.length) {
                                var farg = f_args[idx];
                                var barg = b_args[idx];
                                var name = '_hx_param_' + (farg.name == "_" || farg.name == "" ? '$idx' : farg.name);

                                var toType = farg.t;
                                var fromType = b_args[idx].t;
                                var localVar = new HxbVar(-1, name, VUser(TVOArgument), 0, [], f.pos, fromType);
                                var local = new HxbTypedExpr(TLocal(localVar), fromType, f.pos);

                                paramVars.push(localVar);
                                assign.push(ExprHelper.createCast(local, toType)); // becomes `var <arg> = cast _hx_param_<arg>` below.

                                args.push({
                                    name: name,
                                    opt: b_args[idx].opt,
                                    t: b_args[idx].t,
                                });
                            }

                            TFun(args, b_ret);
                        }

                        case _: f.type;
                    }

                    if (f.expr?.expr != null) {
                        f.expr.expr.expr = switch f.expr.expr.expr {
                            case TFunction({ args: args, t: t, expr: { expr: TBlock(exprs), t: blockt, pos: blockpos } }) if (assign.length > 0 && assign.length == args.length):
                                var rebinds = [for (i in 0...args.length) new HxbTypedExpr(TVar(args[i].v, assign[i]), TVoid, f.pos)];
                                TFunction({
                                    args: [for (i in 0...args.length) { v: paramVars[i], value: retypeNullDefault(args[i].value, paramVars[i].type) }],
                                    t: t,
                                    expr: new HxbTypedExpr(TBlock(rebinds.concat(exprs)), blockt, blockpos)
                                });

                            case _: f.expr.expr.expr;
                        }

                        switch [baseType, f.expr.expr.expr] {
                            case [TFun(_, baseRet), TFunction({ t: TVoid })]
                                if (TypeHelper.goEraseType(baseRet).match(TDynamicAny | TDynamic(_))):
                                coerceVoidReturns(f.expr.expr);
                            case _:
                        }
                    }
                }
            }

            f.type = normalize(f.type);
        }

        writer.types.importTarget = old;
        return roots;
    }

    private function lowerCoroutineField(f: HxbClassField): HxbType {
        return switch f.type {
            case TAbstract({ name: "Coroutine", pack: ["haxe", "coro"] }, _):
                switch [normalize(f.type), f.expr?.expr?.expr] {
                    case [TFun(args, ret), TFunction(tf)] if (args.length == tf.args.length):
                        TFun([for (i in 0...args.length) new HxbFunArg(argName(tf.args[i].v), args[i].opt, args[i].t)], ret);

                    case [t, _]: t;
                }
            case _: f.type;
        }
    }

    private function argName(v: HxbVar): String {
        return v.meta.filter(m -> m.name == ":this").length != 0 ? "this" : v.name;
    }

    private function retypeNullDefault(value: Null<HxbTypedExpr>, t: HxbType): Null<HxbTypedExpr> {
        return switch value?.expr {
            case TConst(TNull): new HxbTypedExpr(TConst(TNull), t, value.pos);
            case _: value;
        }
    }

    private function coerceVoidReturns(fnExpr: HxbTypedExpr): Void {
        switch fnExpr.expr {
            case TFunction(tf):
                var body = TypedExprTools.map(tf.expr, fillBareReturns);
                if (!Semantics.allPathsReturn(body).allPathsReturn) {
                    switch body.expr {
                        case TBlock(el): el.push(ExprHelper.createUntyped("return nil", []));
                        case _:
                    }
                }
                tf.expr = body;
            case _:
        }
    }

    private function fillBareReturns(e: HxbTypedExpr): HxbTypedExpr {
        return switch e.expr {
            case TReturn(null): ExprHelper.createUntyped("return nil", []);
            case TFunction(_): e; // has its own return type
            case _: TypedExprTools.map(e, fillBareReturns);
        }
    }
    
    public function nextTempId(): Int {
        var key = contextStack[contextStack.length - 1].moduleKey;
        var id = tempIds[key] ?? 0;
        tempIds[key] = id + 1;
        return id;
    }

    private function transformBodies(type: HxbModuleType, moduleKey: String, roots: Array<HxbClassField>): Void {
        var old = writer.types.importTarget;
        writer.types.importTarget = moduleKey;

        for (f in roots) {
            if (f.expr?.expr == null) continue;

            var frame = new ContextFrame(passes, type, moduleKey, f);
            contextStack.push(frame);

            var match: HxbTypedExpr -> Void;

            match = node -> {
                for (p in frame.passes) {
                    if (!p.match(node)) continue;
                    frame.pending[p].push(node);
                }

                TypedExprTools.iter(node, match);
            };

            var closePrepass = times.start("transform.prepass");
            prepass(f.expr.expr);
            // A field initializer is compiled separately from its eventual
            // assignment. Reconcile its actual representation here, before
            // the cast passes, rather than emitting an untyped RHS in Hx_New.
            if (f.kind.match(KVar(_))) {
                var converted = TypeHelper.reconcile(f.type, f.expr.expr, f.expr.expr.t);
                if (converted != null) {
                    f.expr.expr = converted;
                    prepass(f.expr.expr);
                }
            }
            closePrepass();

            var closeMatch = times.start("transform.match");
            match(f.expr.expr);
            closeMatch();

            for (i in 0...frame.passes.length) {
                frame.currentPassIndex = i;

                var p = frame.passes[i];
                var queue = frame.pending[p];
                if (queue.length == 0) continue;

                var passName = Type.getClassName(Type.getClass(p)).split(".").pop();
                var close = times.start("transform.passes." + passName);
                var idx = 0;
                while (idx < queue.length) {
                    p.execute(queue[idx], frame);
                    idx++;
                }
                close();
            }

            contextStack.pop();
        }

        var closeNorm = times.start("transform.normalise");
        for (f in roots.filter(f -> f.kind.match(KMethod(_)) && f.expr?.expr != null)) {
            Normaliser.run(f.expr.expr, {}, this);
        }
        closeNorm();

        writer.types.importTarget = old;
    }

    function copyRuntime() {
        #if go
        var libPath = Path.join([ Sys.programPath(), '..', '..', '..', '..' ]);
        #else
        var libPath = Path.join([ Path.directory(Sys.programPath()), '..', '..' ]);
        #end

        var runtimePath = Path.join([ libPath, 'runtime' ]);
        for (entry in FileSystem.readDirectory(runtimePath)) {
            var content = File.getContent(Path.join([ runtimePath, entry ])).replace("\r\n", "\n").substr("package main\n".length);
            var rootFile = Path.join([ outputDirectory, entry ]);
            if (stdImport == null) {
                File.saveContent(rootFile, 'package $topLevelPackage\n$content');
            } else {
                // left over from a single package build
                if (FileSystem.exists(rootFile)) FileSystem.deleteFile(rootFile);
                File.saveContent(Path.join([ outputDirectory, STD_PACKAGE, entry ]), 'package $STD_PACKAGE\n$content');
            }
        }
    }

    public function importedPackageNames(): Array<String> {
        var names = [for (name in externPackages.keys()) name];

        return names
            .concat((imports[writer.types.importTarget] ?? [])
            .map(imp -> imp.split("/").pop()));
    }

    public function defineImportOnModule(moduleKey: String, goImport: String): Void {
        if (!imports.exists(moduleKey)) {
            imports.set(moduleKey, []);
        }

        var localImports = imports[moduleKey];
        if (!localImports.contains(goImport)) {
            localImports.push(goImport);
        }
    }

    public function defineImport(module: ContextFrame, goImport: String): Void {
        if (!imports.exists(module.moduleKey)) {
            imports.set(module.moduleKey, []);
        }

        if (module.field.flags & HxbClassFieldFlag.CfExtern != 0) {
            return;
        }

        var localImports = imports[module.moduleKey];
        if (!localImports.contains(goImport)) {
            localImports.push(goImport);
        }
    }

    private function findRootModules(mainModule: String): Void {
        function refs(mod: HxbModule): Array<String> {
            return [for (types in [mod.classRefs, mod.enumRefs, mod.abstractRefs, mod.typedefRefs]) for (type in types) type.moduleDotPath()];
        }

        var runtimeModules = ["Std", "haxe.Exception", "haxe.iterators.ArrayIterator", "haxe.iterators.ArrayKeyValueIterator"]
            .concat([for (name in ["HxArray", "HxClass", "HxDynamic", "HxEnum", "HxEnumValue", "HxString"]) 'go.haxe.$name']);

        var queue = [mainModule, "go.haxe.HxProfile", "haxe.EventLoop"].concat(runtimeModules);
        while (queue.length > 0) {
            var key = queue.pop();
            var ref = archive.findModule(key, "go");
            if (ref == null || decodedModules.exists(key)) continue;
            var mod = archive.decode(ref);
            decodedModules.set(key, mod);
            queue = queue.concat(refs(mod));
        }

        var std: Map<String, Bool> = [];
        queue = runtimeModules;
        while (queue.length > 0) {
            var key = queue.pop();
            if (std.exists(key) || !decodedModules.exists(key)) continue;
            std.set(key, true);
            queue = queue.concat(refs(decodedModules[key]));
        }

        var users: Map<String, Array<String>> = [];
        for (key => mod in decodedModules) {
            if (std.exists(key)) continue;
            if (!isLibraryFile(mod.file)) queue.push(key);
            for (ref in refs(mod)) {
                if (!users.exists(ref)) users.set(ref, []);
                users[ref].push(key);
            }
        }

        // std can't import the root
        // libs that import root get added to root
        while (queue.length > 0) {
            var key = queue.pop();
            if (rootModules.exists(key)) continue;
            rootModules.set(key, true);
            if (users.exists(key)) queue = queue.concat(users[key]);
        }
    }

    private function isLibraryFile(file: String): Bool {
        if (!file.endsWith(".hx")) return true;
        var path = Path.normalize(file).toLowerCase();
        for (classPath in classPaths) if (path.startsWith(classPath.substr(1))) return classPath.charAt(0) == "-";
        return false;
    }

    private function isStdModule(key: String): Bool {
        return stdImport != null && !rootModules.exists(key);
    }

    private function moduleDirectory(key: String): String {
        return isStdModule(key) ? STD_PACKAGE : "";
    }

    private function packageHeader(isStd: Bool): String {
        if (isStd) return 'package $STD_PACKAGE\n';
        return 'package $topLevelPackage\n' + (stdImport == null ? "" : 'import . "$stdImport"\n');
    }

    private function packageHxStdFooter(isStd: Bool): String {
        return isStd || stdImport == null ? "" : "\nconst _ = HxStd\n";
    }

}

private class ClassInit {

    public var name: String;
    public var index: Int;
    public var order: Int = 0;
    public var def: HxbClass;

    public function new(name: String, index: Int, def: HxbClass) {
        this.name = name;
        this.index = index;
        this.def = def;
    }

}