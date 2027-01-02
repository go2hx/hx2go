package go.reflect;

/**
    A StructTag is the tag string in a struct field.
    
    By convention, tag strings are a concatenation of
    optionally space-separated key:"value" pairs.
    Each key is a non-empty string consisting of non-control
    characters other than space (U+0020 ' '), quote (U+0022 '"'),
    and colon (U+003A ':').  Each value is quoted using U+0022 '"'
    characters and Go string literal syntax.
**/
@:forward
@:go.Type({ name: "StructTag", instanceName: "reflect.StructTag", imports: ["reflect"] })
extern abstract StructTag(_StructTag) from _StructTag to _StructTag {

    @:from static extern inline function fromBasic(value: String): StructTag {
        return _StructTagConv.of(value);
    }

    @:to extern inline function toBasic(): String {
        return go.Syntax.code("string({0})", this);
    }

}

@:go.Type({ name: "StructTag", instanceName: "reflect.StructTag", imports: ["reflect"] })
private extern class _StructTag {

    /**
        Get returns the value associated with key in the tag string.
        If there is no such key in the tag, Get returns the empty string.
        If the tag does not have the conventional format, the value
        returned by Get is unspecified. To determine whether a tag is
        explicitly set to the empty string, use [StructTag.Lookup].
    **/
    @:native("Get") function get(key: String): (String);
    /**
        Lookup returns the value associated with key in the tag string.
        If the key is present in the tag the value (which may be empty)
        is returned. Otherwise the returned value will be the empty string.
        The ok return value reports whether the value was explicitly set in
        the tag string. If the tag does not have the conventional format,
        the value returned by Lookup is unspecified.
    **/
    @:go.Tuple("value", "ok") @:native("Lookup") function lookup(key: String): (go.Tuple<{ value: String, ok: Bool }>);

}

@:go.Type({ name: "reflect", instanceName: "reflect.reflect", imports: ["reflect"] })
private extern class _StructTagConv {

    @:pure @:native("StructTag") static function of<T>(value: T): _StructTag;

}