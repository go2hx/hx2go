package hx2go.util;

using StringTools;

class OutputBuffer {
    #if go
    private var content: go.strings.Builder;
    #else
    private var content: StringBuf;
    #end
    private var indentLevel: Int;
    private var hasContent: Bool = false;
    private var endsWithBrace: Bool = false;

    private static var pads: Array<String> = [""];
    private static var newlinePads: Array<String> = ["\n"];

    private static function padFor(by: Int): String {
        while (pads.length <= by) {
            var pad = pads[pads.length - 1] + "    ";
            pads.push(pad);
            newlinePads.push("\n" + pad);
        }

        return pads[by];
    }

    private static function indent(str: String, by: Int): String {
        if (by <= 0) return str;
        var pad = padFor(by);
        #if go
        return pad + go.Strings.replaceAll(str, "\n", newlinePads[by]);
        #else
        return pad + StringTools.replace(str, "\n", newlinePads[by]);
        #end
    }

    public function new(content: String = "", indentLevel: Int = 0) {
        #if go
        this.content.writeString(content);
        #else
        this.content = new StringBuf();
        this.content.add(content);
        #end
        this.indentLevel = indentLevel;
        track(content);
    }

    private inline function write(text: String): Void {
        #if go
        content.writeString(text);
        #else
        content.add(text);
        #end
    }

    private function track(text: String): Void {
        #if go
        var trimmed = go.Strings.trimRight(text, " \t\n\r\x0B\x0C");
        if (trimmed == "") return;
        hasContent = true;
        endsWithBrace = go.Strings.hasSuffix(trimmed, "}");
        #else
        var i = text.length - 1;
        while (i >= 0) {
            var c = StringTools.fastCodeAt(text, i);
            if ((c < 9 || c > 13) && c != 32) break;
            i--;
        }
        if (i < 0) return;
        hasContent = true;
        endsWithBrace = StringTools.fastCodeAt(text, i) == "}".code;
        #end
    }

    private function trackBuffer(buffer: OutputBuffer): Void {
        if (!buffer.hasContent) return;
        hasContent = true;
        endsWithBrace = buffer.endsWithBrace;
    }

    public function setIndentLevel(indentLevel: Int): Void {
        this.indentLevel = indentLevel;
    }

    public function incrementIndentLevel(): Void {
        this.indentLevel++;
    }

    public function decrementIndentLevel(): Void {
        this.indentLevel--;
    }

    public function add(line: String, indentLevelOffset: Int = 0, ?newLine: Bool): Void {
        write(indent(line, indentLevel + indentLevelOffset));
        if (newLine ?? true) write("\n");
        track(line);
    }

    public function addInline(line: String): Void {
        write(line);
        track(line);
    }

    // TODO switch back to default value args, once supported
    public function addBuffer(buffer: OutputBuffer, indentLevelOffset: Int = 0, ?newLine: Bool): Void {
        write(indent(buffer.toString(), indentLevel + indentLevelOffset));
        if (newLine ?? true) write("\n");
        trackBuffer(buffer);
    }

    public function addBufferInline(buffer: OutputBuffer): Void {
        write(buffer.toString());
        trackBuffer(buffer);
    }

    public function endedWithBlock(): Bool {
        return endsWithBrace;
    }

    public function isEmpty(): Bool {
        return !hasContent;
    }

    public function clear(): Void {
        #if go
        content.reset();
        #else
        content = new StringBuf();
        #end
        hasContent = false;
        endsWithBrace = false;
    }

    public function toString(): String {
        #if go
        return content.string();
        #else
        return content.toString();
        #end
    }
}
