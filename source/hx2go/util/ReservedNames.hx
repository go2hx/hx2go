package hx2go.util;

class ReservedNames {

    private static final reserved: Map<String, Bool> = [for (word in [
        "_",
        "break", "default", "func", "interface", "select",
        "case", "defer", "go", "map", "struct",
        "chan", "else", "goto", "package", "switch",
        "const", "fallthrough", "if", "range", "type",
        "continue", "for", "import", "return", "var",
        "any", "bool", "byte", "comparable",
        "complex64", "complex128", "error", "float32", "float64",
        "int", "int8", "int16", "int32", "int64",
        "rune", "string",
        "uint", "uint8", "uint16", "uint32", "uint64", "uintptr",
        "true", "false", "iota", "nil",
        "append", "cap", "close", "complex", "copy",
        "delete", "imag", "len", "make", "new",
        "panic", "print", "println", "real", "recover",
    ]) word => true];

    public static function reserve(name: String): Void {
        reserved.set(name, true);
    }

    public static function sanitise(name: String): String {
        return reserved.exists(name) ? '_hx_reserved_$name' : name;
    }

}
