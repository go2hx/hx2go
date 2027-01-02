package go.golang_org.x.tools.go.packages;

/**
    A LoadMode controls the amount of detail to return when loading.
    The bits below can be combined to specify which fields should be
    filled in the result packages.
    
    The zero value is a special case, equivalent to combining
    the NeedName, NeedFiles, and NeedCompiledGoFiles bits.
    
    ID and Errors (if present) will always be filled.
    [Load] may return more information than requested.
    
    The Mode flag is a union of several bits named NeedName,
    NeedFiles, and so on, each of which determines whether
    a given field of Package (Name, Files, etc) should be
    populated.
    
    For convenience, we provide named constants for the most
    common combinations of Need flags:
    
    	[LoadFiles]     lists of files in each package
    	[LoadImports]   ... plus imports
    	[LoadTypes]     ... plus type information
    	[LoadSyntax]    ... plus type-annotated syntax
    	[LoadAllSyntax] ... for all dependencies
    
    Unfortunately there are a number of open bugs related to
    interactions among the LoadMode bits:
      - https://go.dev/issue/56633
      - https://go.dev/issue/56677
      - https://go.dev/issue/58726
      - https://go.dev/issue/63517
**/
@:forward
@:go.Type({ name: "LoadMode", instanceName: "packages.LoadMode", imports: ["golang.org/x/tools/go/packages"] })
extern abstract LoadMode(_LoadMode) from _LoadMode to _LoadMode {

    @:from static extern inline function fromBasic(value: go.GoInt): LoadMode {
        return _LoadModeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): LoadMode {
        return _LoadModeConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: LoadMode, b: LoadMode): LoadMode {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: LoadMode, b: LoadMode): LoadMode {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: LoadMode, b: LoadMode): LoadMode {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: LoadMode, b: LoadMode): LoadMode {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: LoadMode, b: LoadMode): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: LoadMode, b: LoadMode): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: LoadMode, b: LoadMode): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: LoadMode, b: LoadMode): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: LoadMode, b: LoadMode): LoadMode {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: LoadMode, b: LoadMode): LoadMode {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: LoadMode, b: LoadMode): LoadMode {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: LoadMode, b: LoadMode): LoadMode {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "LoadMode", instanceName: "packages.LoadMode", imports: ["golang.org/x/tools/go/packages"] })
private extern class _LoadMode {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "packages", instanceName: "packages.packages", imports: ["golang.org/x/tools/go/packages"] })
private extern class _LoadModeConv {

    @:pure @:native("LoadMode") static function of<T>(value: T): _LoadMode;

}