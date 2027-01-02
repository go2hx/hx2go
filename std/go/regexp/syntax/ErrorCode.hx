package go.regexp.syntax;

/**
    An ErrorCode describes a failure to parse a regular expression.
**/
@:forward
@:go.Type({ name: "ErrorCode", instanceName: "syntax.ErrorCode", imports: ["regexp/syntax"] })
extern abstract ErrorCode(_ErrorCode) from _ErrorCode to _ErrorCode {

    @:from static extern inline function fromBasic(value: String): ErrorCode {
        return _ErrorCodeConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "ErrorCode", instanceName: "syntax.ErrorCode", imports: ["regexp/syntax"] })
private extern class _ErrorCode {

    @:native("String") function string(): (String);

}

@:go.Type({ name: "syntax", instanceName: "syntax.syntax", imports: ["regexp/syntax"] })
private extern class _ErrorCodeConv {

    @:pure @:native("ErrorCode") static function of<T>(value: T): _ErrorCode;

}