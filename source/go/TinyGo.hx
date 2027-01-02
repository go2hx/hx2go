package go;

#if macro
import haxe.Json;
import haxe.io.Path;
import haxe.macro.Compiler;
import haxe.macro.Context;
import sys.FileSystem;
import sys.io.Process;

using StringTools;

typedef TinyGoInfo = {
	var goroot: String;
	var goos: String;
	var goarch: String;
	var ?goarm: String;
	var build_tags: Array<String>;
}

class TinyGo {
	static var info: TinyGoInfo;

	public static function enabled(): Bool {
		return Context.defined("go-tinygo");
	}

	public static function check(): Void {
		if (!enabled()) {
			for (define in ["go-flash", "go-monitor", "go-tinygo-flags"]) {
				if (Context.defined(define)) {
					Init.fail('-D $define only works together with -D go-tinygo=<target>');
				}
			}
			return;
		}

		for (define in ["go-os", "go-arch"]) {
			if (Context.defined(define)) {
				Init.fail('-D $define can\'t be combined with -D go-tinygo, the target already decides it');
			}
		}

		if (Context.defined("go-profile")) {
			Init.fail("-D go-profile is not supported by TinyGo");
		}

		// go_tinygo_baremetal for if there is no OS, used to disable certain features like file IO
		if (isBaremetal()) {
			Compiler.define("go-tinygo-baremetal");
		}
	}

	static function target(): String {
		var name = Context.definedValue("go-tinygo");
		if (name == "1" || name == "") {
			Init.fail("-D go-tinygo needs a target, e.g. -D go-tinygo=pico. Run `tinygo targets` for a list");
		}

		return name.endsWith(".json") ? FileSystem.absolutePath(name) : name;
	}

	static function flags(): Array<String> {
		var extra = Context.definedValue("go-tinygo-flags") ?? "";
		return ['-target=${target()}'].concat(extra.split(" ").filter(flag -> flag != ""));
	}

	static function isBaremetal(): Bool {
		return getInfo().build_tags.contains("baremetal");
	}

	static function getInfo(): TinyGoInfo {
		if (info != null) {
			return info;
		}

		var out = "";
		var err = "";
		var code = 1;
		try {
			var proc = new Process("tinygo", ["info", "-json"].concat(flags()));
			out = proc.stdout.readAll().toString();
			err = proc.stderr.readAll().toString();
			code = proc.exitCode();
			proc.close();
		} catch (e: haxe.Exception) {
			err = e.message;
		}

		if (code != 0) {
			var found = try Sys.command("tinygo", ["version"]) == 0 catch (_: haxe.Exception) false;
			Init.fail(found
				? 'tinygo does not accept the target "${target()}": ${err.trim()}\nRun `tinygo targets` for a list'
				: "tinygo not found, see https://tinygo.org/getting-started/install");
		}

		return info = try Json.parse(out) catch (e: haxe.Exception) {
			Init.fail('cannot read the output of tinygo info: ${e.message}');
			null;
		}
	}

	public static function env(): Map<String, String> {
		var info = getInfo();
		var tags = info.build_tags.filter(tag -> !tag.startsWith("go1."));
		var goFlags = Sys.getEnv("GOFLAGS") ?? "";

		return [
			"GOROOT" => info.goroot,
			"GOOS" => info.goos,
			"GOARCH" => info.goarch,
			"GOARM" => info.goarm ?? "",
			"CGO_ENABLED" => "1",
			"GOFLAGS" => '$goFlags -tags=${tags.join(",")}'.trim()
		];
	}

	public static function platform(): String {
		var info = getInfo();
		return ["tinygo", target(), info.goroot, info.goos, info.goarch, info.goarm ?? "", info.build_tags.join(",")].join("/");
	}

	public static function build(sourceOutput: String): Void {
		var out = Context.definedValue("go-build");
		if (out == "1" || out == "") {
			out = Path.join([sourceOutput, 'main.${extension()}']);
		}

		run(sourceOutput, "build", ["-size=short", "-o", FileSystem.absolutePath(out)]);
	}

	static function extension(): String {
		var info = getInfo();
		if (info.goarch == "wasm") {
			return "wasm";
		}

		if (isBaremetal()) {
			return "elf";
		}

		return info.goos == "windows" ? "exe" : "out";
	}

	public static function flash(sourceOutput: String): Void {
		var args = [];
		var port = Context.definedValue("go-flash");
		if (port != "1" && port != "") {
			args.push('-port=$port');
		}

		if (Context.defined("go-monitor")) {
			args = args.concat(["-monitor"]).concat(baudrate());
		}

		run(sourceOutput, "flash", args);
	}

	public static function monitor(sourceOutput: String): Void {
		run(sourceOutput, "monitor", baudrate(), false);
	}

	static function baudrate(): Array<String> {
		var rate = Context.definedValue("go-monitor");
		return rate != "1" && rate != "" ? ['-baudrate=$rate'] : [];
	}

	public static function runProgram(sourceOutput: String): Void {
		run(sourceOutput, "run", [], true, isBaremetal()
			? 'tinygo run failed. It needs an emulator, if "${target()}" has none use -D go-flash to run on the board itself'
			: null);
	}

	static function run(dir: String, command: String, args: Array<String>, withPackage: Bool = true, ?hint: String): Void {
		args = [command].concat(args).concat(flags());
		if (withPackage) {
			args.push(".");
		}

		var cwd = Sys.getCwd();
		Sys.setCwd(dir);
		var code = Sys.command("tinygo", args);
		Sys.setCwd(Path.removeTrailingSlashes(cwd));

		if (code != 0) {
			if (hint != null) {
				Init.fail(hint);
			}
			Sys.exit(code);
		}
	}
}
#end
