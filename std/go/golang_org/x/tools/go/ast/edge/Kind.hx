package go.golang_org.x.tools.go.ast.edge;

/**
    A Kind describes a field of an [ast.Node] struct.
**/
@:forward
@:go.Type({ name: "Kind", instanceName: "edge.Kind", imports: ["golang.org/x/tools/go/ast/edge"] })
extern abstract Kind(_Kind) from _Kind to _Kind {

    @:from static extern inline function fromBasic(value: go.UInt8): Kind {
        return _KindConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Kind {
        return _KindConv.of(value);
    }

    @:to extern inline function toBasic(): go.UInt8 {
        return go.Syntax.code("uint8({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Kind, b: Kind): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Kind, b: Kind): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Kind, b: Kind): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Kind, b: Kind): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Kind, b: Kind): Kind {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Kind", instanceName: "edge.Kind", imports: ["golang.org/x/tools/go/ast/edge"] })
private extern class _Kind {

    /**
        FieldName returns the name of the field.
    **/
    @:native("FieldName") function fieldName(): (String);
    /**
        FieldType returns the declared type of the field.
    **/
    @:native("FieldType") function fieldType(): (go.reflect.Type);
    /**
        Get returns the direct child of n identified by (k, idx).
        n's type must match k.NodeType().
        idx must be a valid slice index, or -1 for a non-slice.
    **/
    @:native("Get") function get(n: go.go.ast.Node, idx: go.GoInt): (go.go.ast.Node);
    /**
        NodeType returns the pointer-to-struct type of the ast.Node implementation.
    **/
    @:native("NodeType") function nodeType(): (go.reflect.Type);
    /**
        String returns a description of the edge kind.
    **/
    @:native("String") function string(): (String);

}

@:go.Type({ name: "edge", instanceName: "edge.edge", imports: ["golang.org/x/tools/go/ast/edge"] })
private extern class _KindConv {

    @:pure @:native("Kind") static function of<T>(value: T): _Kind;

}