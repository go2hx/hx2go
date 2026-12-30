package go.flag;

@:go.Type({ name: "funcValue", instanceName: "flag.funcValue", imports: ["flag"] })
extern typedef FuncValue = haxe.extern.EitherType<(p0: String) -> (go.Error), {
    @:native("Set") function set(s: String): (go.Error);
    @:native("String") function string(): (String);

}>;