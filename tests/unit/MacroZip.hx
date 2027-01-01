package unit;

private class MacroZipHelper {
    public static macro function roundtrip():haxe.macro.Expr {
        var input = haxe.io.Bytes.ofString("hello");
        var packed = haxe.zip.Compress.run(input, 9);
        var output = haxe.zip.Uncompress.run(packed).toString();
        return macro $v{output};
    }
}

function main() {
    assert(MacroZipHelper.roundtrip() == "hello");
    var input = haxe.io.Bytes.ofString("runtime zip roundtrip");
    var packed = haxe.zip.Compress.run(input, 9);
    assert(haxe.zip.Uncompress.run(packed).toString() == input.toString());
}
