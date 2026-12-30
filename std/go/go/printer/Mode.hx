package go.go.printer;

/**
    A Mode value is a set of flags (or 0). They control printing.
**/
@:go.Type({ name: "Mode", instanceName: "printer.Mode", imports: ["go/printer"] })
extern typedef Mode = go.GoUInt;