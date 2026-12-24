package go.go;

/**
    Package printer implements printing of AST nodes.
**/
@:go.Type({ name: "printer", instanceName: "printer.printer", imports: ["go/printer"] })
extern class Printer {

    @:native("RawFormat") static final rawFormat: go.go.printer.Mode;
    @:native("SourcePos") static final sourcePos: go.go.printer.Mode;
    @:native("TabIndent") static final tabIndent: go.go.printer.Mode;
    @:native("UseSpaces") static final useSpaces: go.go.printer.Mode;

    /**
        Fprint "pretty-prints" an AST node to output.
        It calls [Config.Fprint] with default settings.
        Note that gofmt uses tabs for indentation but spaces for alignment;
        use format.Node (package go/format) for output that matches gofmt.
    **/
    @:native("Fprint") static function fprint(output: go.io.Writer, fset: go.Pointer<go.go.token.FileSet>, node: Dynamic): (go.Error);

}