package go.flag;

@:go.Type({ name: "boolFuncValue", instanceName: "flag.boolFuncValue", imports: ["flag"] })
extern typedef BoolFuncValue = haxe.extern.EitherType<(p0: String) -> (go.Error), {
    @:native("IsBoolFlag") function isBoolFlag(): (Bool);
    @:native("Set") function set(s: String): (go.Error);
    @:native("String") function string(): (String);

}>;