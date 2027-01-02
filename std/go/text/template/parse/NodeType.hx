package go.text.template.parse;

/**
    NodeType identifies the type of a parse tree node.
**/
@:forward
@:go.Type({ name: "NodeType", instanceName: "parse.NodeType", imports: ["text/template/parse"] })
extern abstract NodeType(_NodeType) from _NodeType to _NodeType {

    @:from static extern inline function fromBasic(value: go.GoInt): NodeType {
        return _NodeTypeConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): NodeType {
        return _NodeTypeConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: NodeType, b: NodeType): NodeType {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: NodeType, b: NodeType): NodeType {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: NodeType, b: NodeType): NodeType {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: NodeType, b: NodeType): NodeType {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: NodeType, b: NodeType): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: NodeType, b: NodeType): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: NodeType, b: NodeType): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: NodeType, b: NodeType): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: NodeType, b: NodeType): NodeType {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: NodeType, b: NodeType): NodeType {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: NodeType, b: NodeType): NodeType {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: NodeType, b: NodeType): NodeType {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "NodeType", instanceName: "parse.NodeType", imports: ["text/template/parse"] })
private extern class _NodeType {

    /**
        Type returns itself and provides an easy default implementation
        for embedding in a Node. Embedded in all non-trivial Nodes.
    **/
    @:native("Type") function type(): (go.text.template.parse.NodeType);

}

@:go.Type({ name: "parse", instanceName: "parse.parse", imports: ["text/template/parse"] })
private extern class _NodeTypeConv {

    @:pure @:native("NodeType") static function of<T>(value: T): _NodeType;

}