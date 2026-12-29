package unit;
function main() {
    var input = "78daca48cdc9c9070c00062c0215";
    var output = haxe.zip.Compress.run(haxe.io.Bytes.ofString(input), 9);
    assert(haxe.zip.Uncompress.run(output).toString() == input);
}