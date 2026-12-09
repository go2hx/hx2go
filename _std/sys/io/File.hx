package sys.io;

import go.Os;
import go.Go;
import go.Slice;
import go.Byte;
import haxe.io.Bytes;
import go.Syntax;

class File {

    public static function getContent(path: String): String {
        return Go.string(Os.readFile(path).sure());
    }

    public static function saveContent(path: String, content: String): Void {
        Os.writeFile(path, Slice.fromString(content), Syntax.code("0666")).sure();
    }

    public static function getBytes(path: String): Bytes {
        var slice: Slice<Byte> = Os.readFile(path).sure();
        return Bytes.ofData(slice.toArray());
    }

    public static function saveBytes(path: String, bytes: Bytes): Void {
        var data: Slice<Byte> = bytes.getData();
        Os.writeFile(path, Syntax.code("{0}[:{1}]", data, bytes.length), Syntax.code("0666")).sure();
    }

    @:access(sys.io.FileInput)
    public static function read(path:String, binary:Bool = true):FileInput {
        return new FileInput(Os.open(path).sure());
    }

    @:access(sys.io.FileOutput)
    public static function write(path:String, binary:Bool = true):FileOutput {
        return new FileOutput(Os.create(path).sure());
    }

    @:access(sys.io.FileOutput)
    public static function append(path:String, binary:Bool = true):FileOutput {
        return new FileOutput(Os.openFile(path, Os.O_APPEND | Os.O_CREATE | Os.O_WRONLY,  cast 644).sure());
    }

    @:access(sys.io.FileOutput)
    public static function update(path:String, binary:Bool = true):FileOutput {
        return new FileOutput(Os.openFile(path, Os.O_CREATE | Os.O_WRONLY,  cast 644).sure());
    }

    public static function copy(srcPath:String, dstPath:String):Void {
        saveBytes(dstPath, getBytes(srcPath));
    }

}
