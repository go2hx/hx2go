import go.Time;
import go.Os;
import go.Runtime;
import go.Slice;
import go.Error;
import go.Byte;
import go.Syntax;
import go.Go;
import go.Pointer;
import go.os.exec.ExitError;
import go.os.Exec;
import sys.io.FileOutput;
import sys.io.FileInput;
import go.golang_org.x.Term;
import go.GoInt;

class Sys {

    public static function print(v: Dynamic): Void {
        Os.stdout.writeString(Std.string(v));
    }

    public static function println(v: Dynamic): Void {
        Os.stdout.writeString(Std.string(v) + "\n");
    }

    public static function args(): Array<String> {
        var args = Os.args.toArray();
        args.shift();

        return args;
    }

    public static function getEnv(s: String): String {
        var tup = Os.lookupEnv(s);
        if (!tup.p1) { // does not exist
            return null;
        }
        return tup.p0; 
    }

    public static function putEnv(s: String, v: Null<String>): Void {
        if (v == null) Os.unsetenv(s).sure();
        else Os.setenv(s, v).sure();
    }

    public static function sleep(seconds: Float): Void {
        Time.sleep(cast (seconds * 1000 * cast(Time.millisecond, Float)));
    }

    public static function setTimeLocale(loc: String): Bool {
        var locale = Time.loadLocation(loc);
        if (!locale.isOk()) {
            return false;
        }

        Time.local = locale.sure();

        return true;
    }

    public static function getCwd(): String {
		var ret = Os.getwd().sure();
		// Haxe requires a trailing slash for directories
        var sep = go.Os.pathSeparator;
		var trailingSlash : String =  go.Syntax.code("string({0})", sep) ;
		if (go.Strings.hasSuffix(ret, trailingSlash)) { // possibly always untrue
			return ret;
		}
		return ret + trailingSlash;
    }

    public static function setCwd(s: String): Void {
        Os.chdir(s).sure();
    }

    public static function systemName(): String {
        return switch Runtime.GOOS {
            case "windows":
                "Windows";
            case "linux", "android":
                "Linux";
            case "freebsd", "netbsd", "openbsd":
                "BSD";
            case "darwin":
                "Mac";
            default:
                Runtime.GOOS;
        }
    }

    #if !go_tinygo_baremetal
    @:allow(sys.io.Process)
    static function buildCmd(cmd: String, args: Array<String>): Pointer<go.os.exec.Cmd> {
        if (args != null)
            return Exec.command(cmd, ...args);
        if (Runtime.GOOS != "windows")
            return Exec.command("/bin/sh", "-c", cmd);

        var c = Exec.command("cmd.exe");
        var f = go.Reflect.valueOf(c).elem().fieldByName("SysProcAttr");
        var attr = go.Reflect._new(f.type().elem());
        attr.elem().fieldByName("CmdLine").setString('cmd.exe /S /C "$cmd"');
        f.set(attr);
        return c;
    }

    public static function command(cmd: String, args: Array<String>=null): Int {
        var proc = buildCmd(cmd, args);
        proc.stdin = cast Os.stdin;
        proc.stdout = cast Os.stdout;
        proc.stderr = cast Os.stderr;
        var err: Error = proc.run();

        var exitCode: GoInt = 0;
        var exitError: Pointer<ExitError> = null;
        var ok: Bool = false;

        if (err != null) {
            untyped __go__("{0}, {1} = {2}.(*exec.ExitError)", exitError, ok, err);

            if (ok) {
                untyped __go__("{0} = {1}.ProcessState.ExitCode()", exitCode, exitError);
            } else {
                exitCode = -1; // failed to run
            }
        }

        return exitCode;
    }

    #else
    public static function command(cmd: String, args: Array<String>=null): Int {
        throw 'Sys.command is not supported on this board';
    }
    #end

    public static function exit(code: Int): Void {
        go.haxe.HxProfile.stop();
        Os.exit(code);
    }

    public static function time(): Float {
        var tn = Time.now();
        var sec = tn.unixNano().toFloat() / cast(Time.second, Float);
        var off = tn.local().zone().offset;

        return sec + off.toFloat();
    }

    public static function cpuTime(): Float {
        return Sys.time(); // TODO: impl
    }

    @:deprecated("Use programPath instead") public static function executablePath(): String {
        return Sys.programPath();
    }

    public static function programPath(): String {
        return Os.args[0];
    }

    public static function environment(): Map<String, String> {
        var em: Map<String, String> = [];
        var ev: Slice<String> = Os.environ();

        for (entry in ev) {
            var parts: Array<String> = entry.split("=");
            var name: String = parts.shift();
            var value: String = parts.join("=");
            em[name] = value;
        }

        return em;
    }

    @:access(sys.io.FileInput)
    public static function stdin(): haxe.io.Input {
        return new FileInput(Os.stdin);
    }

    @:access(sys.io.FileOutput)
    public static function stdout(): haxe.io.Output {
        return new FileOutput(Os.stdout);
    }

    @:access(sys.io.FileOutput)
    public static function stderr(): haxe.io.Output {
        return new FileOutput(Os.stderr);
    }

    public static function getChar(echo: Bool): Int {
        #if go_tinygo_baremetal
        throw 'Sys.getChar is not supported on this board';
        #else
        // raw mode
        var oldState = Term.makeRaw(Go.int(Os.stdin.fd())).sure();
        // restore to previous mode
        Syntax.defer(() -> Term.restore(Go.int(Os.stdin.fd()), oldState));
        // read byte
        var b = new Slice<Byte>(1);
        Os.stdin.read(b).sure();
        
        if (echo) {
            Sys.println(String.fromCharCode(b[0]));
        }
        return b[0];
        #end
    }

}