package go.go.token;

/**
    Token is the set of lexical tokens of the Go programming language.
**/
@:forward
@:go.Type({ name: "Token", instanceName: "token.Token", imports: ["go/token"] })
extern abstract Token(_Token) from _Token to _Token {

    @:from static extern inline function fromBasic(value: go.GoInt): Token {
        return _TokenConv.of(value);
    }

    @:from static extern inline function fromInt(value: Int): Token {
        return _TokenConv.of(value);
    }

    @:to extern inline function toBasic(): go.GoInt {
        return go.Syntax.code("int({0})", this);
    }

    @:op(A + B) static extern inline function add(a: Token, b: Token): Token {
        return go.Syntax.code("({0} + {1})", a, b);
    }

    @:op(A / B) static extern inline function div(a: Token, b: Token): Token {
        return go.Syntax.code("({0} / {1})", a, b);
    }

    @:op(A * B) static extern inline function mul(a: Token, b: Token): Token {
        return go.Syntax.code("({0} * {1})", a, b);
    }

    @:op(A - B) static extern inline function sub(a: Token, b: Token): Token {
        return go.Syntax.code("({0} - {1})", a, b);
    }

    @:op(A > B) static extern inline function gt(a: Token, b: Token): Bool {
        return go.Syntax.code("({0} > {1})", a, b);
    }

    @:op(A >= B) static extern inline function gte(a: Token, b: Token): Bool {
        return go.Syntax.code("({0} >= {1})", a, b);
    }

    @:op(A < B) static extern inline function lt(a: Token, b: Token): Bool {
        return go.Syntax.code("({0} < {1})", a, b);
    }

    @:op(A <= B) static extern inline function lte(a: Token, b: Token): Bool {
        return go.Syntax.code("({0} <= {1})", a, b);
    }

    @:op(A & B) static extern inline function and(a: Token, b: Token): Token {
        return go.Syntax.code("({0} & {1})", a, b);
    }

    @:op(A % B) static extern inline function mod(a: Token, b: Token): Token {
        return go.Syntax.code("({0} % {1})", a, b);
    }

    @:op(A | B) static extern inline function or(a: Token, b: Token): Token {
        return go.Syntax.code("({0} | {1})", a, b);
    }

    @:op(A ^ B) static extern inline function xor(a: Token, b: Token): Token {
        return go.Syntax.code("({0} ^ {1})", a, b);
    }

}

@:go.Type({ name: "Token", instanceName: "token.Token", imports: ["go/token"] })
private extern class _Token {

    /**
        IsKeyword returns true for tokens corresponding to keywords;
        it returns false otherwise.
    **/
    @:native("IsKeyword") function isKeyword(): (Bool);
    /**
        IsLiteral returns true for tokens corresponding to identifiers
        and basic type literals; it returns false otherwise.
    **/
    @:native("IsLiteral") function isLiteral(): (Bool);
    /**
        IsOperator returns true for tokens corresponding to operators and
        delimiters; it returns false otherwise.
    **/
    @:native("IsOperator") function isOperator(): (Bool);
    /**
        Precedence returns the operator precedence of the binary
        operator op. If op is not a binary operator, the result
        is LowestPrecedence.
    **/
    @:native("Precedence") function precedence(): (go.GoInt);
    /**
        String returns the string corresponding to the token tok.
        For operators, delimiters, and keywords the string is the actual
        token character sequence (e.g., for the token [ADD], the string is
        "+"). For all other tokens the string corresponds to the token
        constant name (e.g. for the token [IDENT], the string is "IDENT").
    **/
    @:native("String") function string(): (String);

}

@:go.Type({ name: "token", instanceName: "token.token", imports: ["go/token"] })
private extern class _TokenConv {

    @:pure @:native("Token") static function of<T>(value: T): _Token;

}