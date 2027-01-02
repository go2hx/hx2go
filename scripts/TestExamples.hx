function main() {
	for (dir in sys.FileSystem.readDirectory("examples")) {
		// env vars
		Sys.putEnv("GOEXPERIMENT", "simd"); // note: may be emulated on some platforms (e.g. apple silicon)

		var args = ["haxe", 'examples/$dir/build.hxml', '--macro', 'include("go")'];
		// skip for CI
		switch dir {
			case "miqt", "gtk", "http_fileserver", "ebiten", "ssh_client", "bluetooth", "ollama", "tsnet", "go-app", "audio-visualiser", "tinygo_blinky", "tinygo_uefi":
				#if compile_only
				args.push("--no-output");
				#else
				continue;
				#end
			default:
				#if compile_only
				continue;
				#end
		}
		// run
		Sys.println(args.join(" "));
		var code = Sys.command(args.shift(), args);
		if (code != 0)
			Sys.exit(code);
	}
}
