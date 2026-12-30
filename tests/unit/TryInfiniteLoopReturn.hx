package unit;

private function read(i:haxe.io.Input):Int {
    try {
        while (true) {
            if (i.readByte() == 255) return 1;
        }
        return 0;
    } catch (e:haxe.io.Eof) {
        return 0;
    }
}

function main() {
    assert(read(new haxe.io.BytesInput(haxe.io.Bytes.ofString("a"))) == 0);
    assert(read(new haxe.io.BytesInput(haxe.io.Bytes.ofHex("ff"))) == 1);
}
