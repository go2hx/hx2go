package go;

using Lambda;

#if (macro)
import sys.io.File;
import hx2go.version.Version;
import sys.FileSystem;
import haxe.macro.PlatformConfig;
import haxe.macro.Compiler;
import haxe.macro.Context;
import haxe.Timer;
import haxe.io.Path;
import haxe.hxb.WriterConfig;
import haxe.macro.Type;

class Init {
	@:persistent static var builtLibs = "";
	static final pcre2Lib = "github.com/go-regexp/pcre2";
	static final pcre2Version = "v0.1.0";
	static final targetVars = ["GOOS" => "go-os", "GOARCH" => "go-arch"];

	static function restoreHostEnv():Void {
		for (name in targetVars.keys()) {
			var key = 'HX2GO_HOST_$name';
			var saved = Sys.getEnv(key);

			if (saved == null) {
				Sys.putEnv(key, ":" + (Sys.getEnv(name) ?? ""));
			} else {
				Sys.putEnv(name, saved.substr(1));
			}
		}
	}

	static function applyTargetEnv():Void {
		for (name => define in targetVars) {
			var value = Context.definedValue(define);
			if (value == null) {
				continue;
			}

			if (value == "1" || value == "") {
				fail('-D $define needs a value, e.g. -D $define=${name == "GOOS" ? "windows" : "arm64"}');
			}

			Sys.putEnv(name, value);
		}
	}

	// --macro go.Init.addStd()
	public static function addStd() {
		restoreHostEnv();
		if (!Context.defined("custom-target")) {
			if (getGoLibs().length > 0) {
				Context.warning("-D go-lib has no effect outside the Go target", Context.currentPos());
			}
			return;
		}

		Compiler.define("no-tre"); // forcibly disable it for now...
		var self = Context.resolvePath("go/Init.hx");
		var path = Path.join([ Path.directory(self), '..', '..' ]);
		// override layer first so its modules take priority over both the Go's std
		// (std/) and Haxe's std.
		var path_std = Path.join([ path, '_std' ]);
		Compiler.addClassPath(path_std);
		var pathstd = Path.join([ path, 'std' ]);
		Compiler.addClassPath(pathstd);

		var absoluteOutput = FileSystem.absolutePath(Compiler.getOutput());

		var librariesOutput = Path.join([ absoluteOutput, "libs" ]);
		if (!FileSystem.exists(librariesOutput)) {
			FileSystem.createDirectory(librariesOutput);
		}
		Compiler.addClassPath(librariesOutput);

		var sourceOutput = Path.join([absoluteOutput, "main"]);
		var newGoMod = initGoMod(sourceOutput, pathstd);

		var libraries = getGoLibs();
		if (Context.defined("go-pcre2") && !libraries.exists(lib -> lib.split("@")[0] == pcre2Lib)) {
			libraries.push('$pcre2Lib@$pcre2Version');
		}

		var platform = '${Context.definedValue("go-os") ?? ""}/${Context.definedValue("go-arch") ?? ""}';
		var libKey = libraries.concat([platform]).join("+");
		if (libraries.length > 0 && builtLibs != libKey) {

			var libset = libraries.copy();
			libset.sort((a, b) -> a > b ? 1 : -1);
			var libCache = libset.concat([platform]).join("\n");
			var libCachePath = Path.join([librariesOutput, ".libset"]);
			var prevLibCache = FileSystem.exists(libCachePath) ? File.getContent(libCachePath) : "";
			var forceRebuild = rebuildBool(path, false);

			if (newGoMod || prevLibCache != libCache) {
				applyTargetEnv();
				addGoLibs(sourceOutput, libraries);
				restoreHostEnv();
			}

			var externDir = Path.join([path, "hx2go-extern"]);
			if (!FileSystem.exists(externDir)) {
				fail('hx2go-extern submodule not found at $externDir — run: git submodule update --init hx2go-extern');
			}
			var bin = Path.join([externDir, "output/main", executable("main")]);
			if (!FileSystem.exists(bin) || forceRebuild) {
				Sys.println("Building hx2go-extern...");
				var oldCwd = Sys.getCwd();
				Sys.setCwd(externDir);
				var code = Sys.command("haxe", ["Compile.hxml"]);
				Sys.setCwd(Path.removeTrailingSlashes(oldCwd));
				if (code != 0)
					Sys.exit(code);
			}
			var externArgs = libraries.concat(["-moddir", sourceOutput, "-genfile", Path.join([pathstd, "gen"]), librariesOutput, Sys.getCwd()]);
			if (Context.defined("go-cgo"))
				externArgs.unshift("-cgo");
			applyTargetEnv();
			var code = Sys.command(bin, externArgs);
			restoreHostEnv();
			if (code != 0)
				Sys.exit(code);
			File.saveContent(libCachePath, libCache);
			builtLibs = libKey;
		}
	}

	static function rebuildBool(path:String, change:Bool):Bool {
		var rebuild = false;
		if (Context.defined("rebuild") || Context.defined("go-rebuild")) {
		    rebuild = true;
		} else if (!Context.defined("no-rebuild") && !Context.defined("go-no-rebuild")) {
			if (!FileSystem.exists(getBin(path)) || Version.stale(path, change))
				rebuild = true;
		}
		return rebuild;
	}

	static function getBin(path:String):String {
		return Path.join([ path, "output/bootstrap/main", executable("main") ]);
	}

	static function fail(message: String): Void {
		var out = Sys.stderr();
		out.writeString('[hx2go] $message\n');
		out.flush();
		Sys.exit(1);
	}

	static function getGoLibs():Array<String> {
		var args = Sys.args();
		var libs = [];
		var i = 0;
		while (i < args.length) {
			if (args[i] == "-D" && args[i + 1] != null && StringTools.startsWith(args[i + 1], "go-lib=")) {
				libs.push(args[i + 1].substr("go-lib=".length));
			}
			i++;
		}
		return libs;
	}

	static function goPackage():String {
		var goPackage = Context.definedValue("go-package") ?? "main";
		if (goPackage == "1" || goPackage == "")
			fail("-D go-package needs a package name, e.g. -D go-package=mypackage");
		return goPackage;
	}

	static function initGoMod(sourceOutput:String, std:String):Bool {
		var goMod = Path.join([sourceOutput, "go.mod"]);
		if (FileSystem.exists(goMod))
			return false;
		FileSystem.createDirectory(sourceOutput);
		// copy over std's go.mod to source's output
		File.copy(Path.join([std, "go.mod"]), goMod);
		File.copy(Path.join([std, "go.sum"]), Path.join([sourceOutput, "go.sum"]));
		if (Sys.command("go", ["-C", sourceOutput, "mod", "edit", "-module=" + goPackage()]) != 0)
			fail('cannot create $goMod');
		return true;
	}

	static function addGoLibs(sourceOutput:String, libs:Array<String>) {
		var pkgs = [];
		var gets = [];
		for (lib in libs) {
			// specify @version_tag
			var parts = lib.split("@");
			var libName = StringTools.replace(parts[0], "/...", "");

			// if lib@version 
			// or lib/... missing from go.mod
			if (parts.length > 1 || (libName != parts[0] && getCommandOutput(sourceOutput, ["list", "-mod=mod", "-e", parts[0]], false) == ""))
				gets.push(lib);
			pkgs.push(parts[0]);
		}

		if (gets.length > 0 && Sys.command("go", ["-C", sourceOutput, "get"].concat(gets)) != 0) {
			fail('go get ${gets.join(" ")} failed');
		}
		// adds missing packages, fail on reported errors
		var errors = getCommandOutput(sourceOutput, ["list", "-mod=mod", "-e", "-deps", "-f", "{{if .Error}}{{.ImportPath}}: {{.Error}}{{end}}"].concat(pkgs));
		if (errors != "")
			fail(errors);
	}

	static function getCommandOutput(sourceOutput:String, args:Array<String>, printStderr = true):String {
		args = ["-C", sourceOutput].concat(args);
		Sys.println("go " + args.join(" "));
		var proc = new sys.io.Process("go", args);
		var out = proc.stdout.readAll().toString();
		var err = proc.stderr.readAll().toString();
		if (printStderr)
			Sys.print(err);
		proc.close();
		return StringTools.trim(out);
	}
	// --custom-target go=output
	public static function init() {
		addCustomDefines();
		var anyPath = {
			pack: ["go"],
			name: "InitRandomPackage"
		};

		var newConfig: PlatformConfig = {
			staticTypeSystem: true,
			sys: true,
			capturePolicy: None, // might need WrapRef if issues happen
			padNulls: true,
			addFinalReturn: false, // prevent issues with nullability, change to true if this causes issues itself.
			overloadFunctions: false, // we don't support this
			reservedTypePaths: [],
			supportsFunctionEquality: true, // TODO: check?
			usesUtf16: false,
			thisBeforeSuper: false,
			supportsThreads: true,
			supportsUnicode: true,
			supportsRestArgs: true, // we should change this if we run into issues that are difficult to solve
			exceptions: {
				nativeThrows: [anyPath],
				nativeCatches: [anyPath],
				avoidWrapping: true,
				wildcardCatch: anyPath,
				baseThrow: anyPath,
			},
			scoping: {
				scope: BlockScope,
				flags: [
					VarHoisting,
					NoShadowing
				], // TODO: review
			},
			supportsAtomics: true
		};

		var root = Sys.getCwd();
		var absoluteOutput = FileSystem.absolutePath(Compiler.getOutput());

		var archiveOutput = Path.join([ absoluteOutput, "target.hxb" ]);
		var resOutput = Path.join([ absoluteOutput, "resources" ]);
		var librariesOutput = Path.join([ absoluteOutput, "libs" ]);
		var sourceOutput = Path.join([ absoluteOutput, "main" ]);

		if (!FileSystem.exists(absoluteOutput)) {
			FileSystem.createDirectory(absoluteOutput);
		}

		if (!FileSystem.exists(resOutput)) {
			FileSystem.createDirectory(resOutput);
		}

		Compiler.setPlatformConfiguration(newConfig);

		if (Context.defined("display") || Context.defined("times.macro")) {
			return;
		}

		var hxbConf: WriterConfig = {
			archivePath: archiveOutput,
			targetConfig: {
				generate: true,
				generateDocumentation: true
			}
		};
		
		Compiler.setHxbWriterConfiguration(hxbConf);

		if (Context.defined("analyzer-optimize")) {
			Context.onAfterTyping(skipUnsafeFields);
		}

		var initOrder: Array<String> = [];
		Context.onGenerate(types -> {
			for (t in types) switch t {
				case TInst(c, _):
					final cl = c.get();
					initOrder.push(cl.pack.concat([cl.name]).join('.'));
				case _:
			}
		}, false);

		Context.onAfterGenerate(() -> {
			if (!FileSystem.exists(archiveOutput)) {
				fail("cannot find HXB! something went wrong, perhaps the onAfterGenerate callback fired too early?");
			}

			var goPackage = goPackage();
			var noEntry = Context.defined("go-no-entry");

			final mainClass = Compiler.getConfiguration().mainClass;
			final mainClassName = mainClass.pack.length > 0 ? '${mainClass.pack.join(".")}.${mainClass.name}' : '${mainClass.name}';

			var singleFile = Context.defined("go-single-file");
			var profileEnabled = Context.defined("go-profile");
			var sourcelineComments = Context.defined("go-sourceline-comments");
			var sourcemaps = !Context.defined("go-no-sourcemap");
			var times = Context.defined("go-times");
			var self = Context.resolvePath("go/Init.hx");
			var path = Path.join([ Path.directory(self), '..', '..' ]);
			var disableIncrementalCache = rebuildBool(path, false) || Context.defined("go-disable-cache") || Context.defined("go-no-cache");

			var codegenVersion = Version.gitVersion(path);

			var resourceMap: Map<String, String> = [];
			var i = 0;
			for (name => bytes in Context.getResources()) {
				var p = Path.join([ resOutput, '$i.bin' ]);
				File.saveBytes(p, bytes);
				resourceMap[name] = p;
				i++;
			}

			var orderPath = Path.join([ resOutput, 'init_order.bin' ]);
			File.saveContent(orderPath, initOrder.join('\n'));
			resourceMap['__hx2go_init_order__'] = orderPath;

			var classPathsPath = Path.join([ resOutput, 'class_paths.bin' ]);
			File.saveContent(classPathsPath, classPaths([Path.join([ path, '_std' ]), Path.join([ path, 'std' ]), librariesOutput]).join('\n'));
			resourceMap['__hx2go_class_paths__'] = classPathsPath;

			var res = haxe.Serializer.run(resourceMap);

			if (!Context.defined("no-compilation")) {
				if (!Context.defined("go-no-bootstrap")) {
					final bin = getBin(path);
					if (rebuildBool(path, false)) {
						Sys.println("Creating a Go version of the compiler");
						Sys.setCwd(path);
						var code = Sys.command('haxe Bootstrap.hxml -D go-no-rebuild');
						if (code != 0)
							fail('bootstrap failed, $bin might be stale');
						Sys.setCwd(Path.removeTrailingSlashes(root));
					}
					var args = [archiveOutput, sourceOutput, mainClassName, singleFile ? "1" : "0", sourcelineComments ? "1" : "0", res, times ? "1" : "0", codegenVersion, disableIncrementalCache ? "1" : "0", sourcemaps ? "1" : "0", goPackage, noEntry ? "1" : "0", profileEnabled ? "1" : "0"];
					var code = Sys.command(bin, args);
					if (code != 0)
						fail("compiler failed");
				} else {
					final bin = Path.join(["Compile-eval.hxml"]);
					var args = [bin, archiveOutput, sourceOutput, mainClassName, singleFile ? "1" : "0", sourcelineComments ? "1" : "0", res, times ? "1" : "0", codegenVersion, disableIncrementalCache ? "1" : "0", sourcemaps ? "1" : "0", goPackage, noEntry ? "1" : "0", profileEnabled ? "1" : "0"];
					var oldCwd = Sys.getCwd();
					Sys.setCwd(path);
					var code = Sys.command("haxe", args);
					Sys.setCwd(Path.removeTrailingSlashes(oldCwd));
					if (code != 0)
						fail("compiler(eval) failed");
				}
			}

			applyTargetEnv();

			if (!Context.defined("no-compilation")) {
				if (Context.defined("go-build")) {
					goBuild(sourceOutput);
				}

				if (Context.defined("go-run")) {
					runGo(["-C", sourceOutput, "run", "."]);
				}
			}
		});
	}

	/**
		Skips fields where the analyzer would change behaviour, as it cannot see:
			- Syntax.code writing to a local
			- Syntax.code opening a block which spans multiple expressions
			- a local being a copy of a go value type
			- a pointer being taken to a local
	**/
	static function skipUnsafeFields(types:Array<ModuleType>):Void {
		function check(cf:ClassField):Void {
			var e = cf.expr();
			if (e != null && !cf.meta.has(":analyzer") && isUnsafe(e)) {
				cf.meta.add(":analyzer", [macro no_optimize], cf.pos);
			}
		}

		for (t in types) switch t {
			case TClassDecl(_.get() => cl) if (!cl.isExtern):
				for (cf in cl.fields.get().concat(cl.statics.get())) check(cf);
				if (cl.constructor != null) check(cl.constructor.get());
			case _:
		}
	}

	static function isUnsafe(e:TypedExpr):Bool {
		switch e.expr {
			case TCall({ expr: TField(_, FStatic(_.get() => { name: "Syntax", pack: ["go"] }, _.get() => { name: "code" })) }, args):
				switch args[0].expr {
					case TConst(TString(template)) if (writesLocal(template) || isOpenBlock(template)): return true;
					case _:
				}
			case TCast(inner, _) if (isPointer(e.t) && !isPointer(inner.t)):
				return true;
			case TVar(v, init) if (init != null && isValueType(v.t) && !isFreshValue(init)):
				return true;
			case _:
		}
		var found = false;
		haxe.macro.TypedExprTools.iter(e, c -> found = found || isUnsafe(c));
		return found;
	}

	// `x = `, `{0}, {1} = `, `{0} += `, `{0}++` and `&{0}`, but not `{0}[{1}] = ` or `*{0} = `, as those don't write to the local itself.
	static function writesLocal(template:String):Bool {
		if (template.indexOf("&{") != -1) return true;

		for (line in template.split("\n")) for (stmt in line.split(";")) {
			for (target in assignTargets(StringTools.trim(stmt)).split(",")) {
				target = StringTools.trim(target);
				if (target != "" && !StringTools.startsWith(target, "*") && !StringTools.endsWith(target, "]")) return true;
			}
		}
		return false;
	}

	// everything left of the assignment, or an empty string if there is none.
	static function assignTargets(stmt:String):String {
		var end = -1;
		if (StringTools.endsWith(stmt, "++") || StringTools.endsWith(stmt, "--")) end = stmt.length - 2;

		for (i in 1...stmt.length) {
			if (end != -1) break;
			if (stmt.charAt(i) != "=" || stmt.charAt(i + 1) == "=") continue;

			switch stmt.charAt(i - 1) {
				case "=" | "!" | ":": // ==, != and :=
				case "<" | ">" if (stmt.charAt(i - 2) != stmt.charAt(i - 1)): // <= and >=, but not <<= and >>=
				case _: end = i;
			}
		}

		// `{0}[1] +` -> `{0}[1]`
		while (end > 0 && "+-*/%&|^<> ".indexOf(stmt.charAt(end - 1)) != -1) end--;
		return end == -1 ? "" : stmt.substr(0, end);
	}

	static function isOpenBlock(template:String):Bool {
		var code = StringTools.trim(template);
		return code.split("{").length != code.split("}").length
		|| (StringTools.endsWith(code, ":") && (StringTools.startsWith(code, "case ") || StringTools.startsWith(code, "default")));
	}

	static function isPointer(t:Type):Bool {
		return haxe.macro.TypeTools.follow(t).match(TAbstract(_.get() => { name: "Pointer", pack: ["go"] }, _));
	}

	static function isValueType(t:Type):Bool {
		return switch haxe.macro.TypeTools.follow(t) {
			case TAbstract(_.get() => { name: "Value" | "GoArray", pack: ["go"] }, _): true;
			case TInst(_.get() => cl, _): cl.isExtern && !cl.isInterface && cl.meta.has(":go.Type");
			case _: false;
		}
	}

	static function isFreshValue(e:TypedExpr):Bool {
		return switch e.expr {
			case TNew(_) | TCall(_) | TConst(_) | TObjectDecl(_): true;
			case TParenthesis(e) | TMeta(_, e) | TCast(e, _): isFreshValue(e);
			case _: false;
		}
	}

	/**
		prefixes:
			`+` for user code,
			`-` for std and haxelibs
	**/
	static function classPaths(std:Array<String>):Array<String> {
		var config = Compiler.getConfiguration();
		var paths = new Map<String, String>();
		function add(path:String, mark:String) {
			if (FileSystem.exists(path)) paths.set(Path.addTrailingSlash(Path.normalize(FileSystem.fullPath(path))).toLowerCase(), mark);
		}

		for (path in config.stdPath.concat(std)) add(path, "-");
		for (i => arg in config.args) { 
			if (arg == "-libcp-of") add(config.args[i + 2], "-");
		}

		for (i => arg in config.args) if (arg == "-cp" || arg == "-p" || arg == "--class-path") {
			add(config.args[i + 1], "+");
		}

		var sorted = [for (path in paths.keys()) path];
		sorted.sort((a, b) -> b.length - a.length);
		return sorted.map(path -> paths[path] + path);
	}

	static function goBuild(sourceOutput:String):Void {
		var args = ["-C", sourceOutput, "build"];
		var out = Context.definedValue("go-build");
		if (out != "1" && out != "") {
			args.push("-o");
			args.push(FileSystem.absolutePath(out));
		}

		runGo(args.concat(["."]));
	}

	static function runGo(args:Array<String>):Void {
		var code = Sys.command("go", args);
		if (code != 0) {
			Sys.exit(code);
		}
	}

	static function addCustomDefines() {
		// register custom defines
		Compiler.registerCustomDefine({
			define: "go-rebuild",
			doc: "rebuild the hx2go compiler (bootstrapped)",
		});
		Compiler.registerCustomDefine({
			define: "go-no-bootstrap",
			doc: "do not use the bootrapped version of the compiler (running on the Go target)",
		});
		Compiler.registerCustomDefine({
			define: "go-lib=",
			doc: "automatic extern generation of a given Go library",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-cgo",
			doc: "run cgo during -D go-lib extern generation",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-pcre2",
			doc: "use a PCRE2 engine for EReg instead of Go's regexp, uses github.com/go-regexp/pcre2",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-single-file",
			doc: "output a single Go file",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-sourceline-comments",
			doc: "output source line comments",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-times",
			doc: "measure and report hx2go transpile times (per phase and per pass)",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-profile",
			doc: "emit runtime/pprof CPU + heap profiling into main() (writes cpu.pprof / mem.pprof)",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-no-cache",
			doc: "disables the incremental cache",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-package=",
			doc: "name of the generated Go package (and go.mod module), instead of main",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-no-entry",
			doc: "do not emit func main(); the package boots itself with func init()",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-os=",
			doc: "target operating system, sets GOOS for go-lib externs and --cmd",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-arch=",
			doc: "target architecture, sets GOARCH for go-lib externs and --cmd",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-build",
			doc: "run go build on the output, -D go-build=path sets the executable path",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomDefine({
			define: "go-run",
			doc: "run go run on the output",
			platforms: [CustomTarget("go")],
		});
		// register custom metadata
		Compiler.registerCustomMetadata({
			metadata: "go.Type",
			doc: "Set an extern typdef or class to a Go type",
			params: ['{
				name:String,
				instanceName:String,
				topLevel:Bool,
				pascalCase:Bool,
				imports:Array<String>,
			}'],
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomMetadata({
			metadata: "go.Tuple",
			doc: "",
		});
		Compiler.registerCustomMetadata({
			metadata: "go.Export",
			doc: "",
		});
		Compiler.registerCustomMetadata({
			metadata: "go.Tag",
			doc: "Go struct tag",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomMetadata({
			metadata: "tag",
			doc: "Go struct tag",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomMetadata({
			metadata: "go.VTableTag",
			doc: "Go struct tag on VTable field",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomMetadata({
			metadata: "vtableTag",
			doc: "Go struct tag on VTable field",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomMetadata({
			metadata: "go.WasmImport",
			doc: "Import a static extern function from the wasm host: @:go.WasmImport(\"module\", \"name\")",
			platforms: [CustomTarget("go")],
		});
		Compiler.registerCustomMetadata({
			metadata: "go.WasmExport",
			doc: "Export a static function to the wasm host: @:go.WasmExport(\"name\")",
			platforms: [CustomTarget("go")],
		});
	}

	private static function executable(path: String): String {
		return if (Sys.systemName().toLowerCase() == "windows") {
			path + '.exe';
		}else{
			path;
		}
	}
}
#end
