package go.go.ast;

/**
    A FieldFilter may be provided to [Fprint] to control the output.
**/
@:go.Type({ name: "FieldFilter", instanceName: "ast.FieldFilter", imports: ["go/ast"] })
extern typedef FieldFilter = (name: String, value: go.reflect.Value) -> (Bool);