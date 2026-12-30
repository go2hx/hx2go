package hx2go.writers;

import hx2go.util.OutputBuffer;
import hxb.HxbModuleType;
import hxb.HxbType;
import hxb.TypePath;
import hx2go.util.StringConversions;
import hxb.Ast.HxbMetaEntry;
import hxb.Ast.HxbExpr;
import hx2go.util.ObjectFieldHelper;
import hx2go.util.TypeHelper;
import hxb.flags.HxbClassFlag;

class TypeWriter extends WriterImpl {

    public var importTarget: String = "";

    // flushed by takeArrayInit() into the given module
    public var arrayElemTypes: Map<String, Bool> = new Map();

    // creates a func init() of all of the arrayElemTypes
    public function takeArrayInit(): OutputBuffer {
        var buf = new OutputBuffer();

        var elems = [for (k in arrayElemTypes.keys()) k];
        arrayElemTypes.clear();
        if (elems.length == 0) {
            return buf;
        }

        elems.sort((a, b) -> a < b ? -1 : (a > b ? 1 : 0));

        buf.add("");
        buf.add("func init() {");
        for (e in elems) {
            buf.add('HxRegisterArrayConstructor[${e}]()', 1);
        }
        buf.add("}");

        return buf;
    }

    public function writeModuleTypeDecl(type: HxbModuleType): OutputBuffer {
        return switch type {
            case MClass(v): writer.classes.writeClass(v);
            case MTypedef(t): writer.types.writeTypedef(t);
            case MEnum(e): writer.enums.writeEnum(e);
            case MAbstract(a): writeAbstract(a);
            case _: new OutputBuffer();
        }
    }

    public function writeAbstract(a: HxbAbstract): OutputBuffer {
        var buf = new OutputBuffer();

        if (a.isExtern) {
            return buf;
        }

        for (m in a.meta) {
            if (m.name == ":go.Type") return buf; // skip externs
        }

        var statics: Array<String> = switch (a.impl != null ? writer.context.resolve(a.impl) : null) {
            case MClass(c): c.statics.map(f -> f.name);
            case _: [];
        }

        buf.add('');
        buf.add('var ${StringConversions.typePathAbstractName(a.path)}_RTTI = Hx_Obj_go_haxe_hxclass_CreateInstance(');
        buf.add('"${a.path.dotPath()}",', 1);
        buf.add('HxMakeArray[string](${statics.map(f -> '"${f}"').join(", ")}),', 1);
        buf.add('HxMakeArray[string](),', 1);
        buf.add('nil,', 1);
        buf.add("HxMakeArray[*Hx_Obj_go_haxe_hxclass](),", 1);
        buf.add('func (params HxArray[any]) any {', 1);
        buf.add('return nil', 2);
        buf.add('},', 1);
        buf.add('func () any {', 1);
        buf.add('return nil', 2);
        buf.add('},', 1);
        buf.add('${abstractMeta(a)},', 1);
        buf.add('func (name string) any { return nil },', 1);
        buf.add(')');

        return buf;
    }

    function abstractMeta(a: HxbAbstract): String {
        var meta = MetaWriter.build(a.meta, [], []);
        return meta == null ? "nil" : writer.exprs.writeExpr(meta).toString();
    }

    public function writeTypedef(t: HxbTypedef): OutputBuffer {
        var buf = new OutputBuffer();
        for (m in t.meta) {
            if (m.name == ":go.Type") return buf; // skip externs
        }

        buf.add("");

        // required as otherwise an internal Go compiler error occurs
        // by an alias forcing an eager underlying resolution returning nil
        var norm = writer.context.normalize(t.type);
        var isFunc = norm.match(TFun(_, _));
        var eq = isFunc ? "" : "= ";

        // skip generating typedefs for @:generic classes
        switch norm {
            case TInst(tp, params): switch writer.context.resolve(tp) {
                case MClass(cls) if (writer.context.isGenericTemplate(cls)): return buf;
                case _: null;
            }

            case _: null;
        }

        buf.add('type ${StringConversions.typePathTypedefName(t.path)} ${eq}${writeHxbType(t.type)}');

        return buf;
    }

    public function writeExternType(meta: HxbMetaEntry, params: Array<HxbType>): String {
        var name = "any";
        var hasInstanceName: Bool = false;

        switch meta.params[0]?.expr {
            case EObjectDecl(options): for (opt in options) {
                switch opt.name {
                    case "name" if (!hasInstanceName):
                        name = ObjectFieldHelper.readString(opt);

                    case "instanceName":
                        name = ObjectFieldHelper.readString(opt);
                        hasInstanceName = true;

                    case "imports":
                        for (imp in ObjectFieldHelper.readStringList(opt)) {
                            if (importTarget == "") {
                                throw "blank import target";
                            }

                            writer.context.defineImportOnModule(importTarget, imp);
                        }
                }
            }

            case _: null;
        }

        return if (params.length == 0) name;
        else name + '[${params.map(p -> writeHxbType(p)).join(", ")}]';
    }

    public function writeModuleType(type: TypePath, params: Array<HxbType>, asValue: Bool = false): String {
        var mod = writer.context.resolve(type);
        if (mod == null) {
            return '*' + StringConversions.typePathClassInstanceName(type);
        }

        var tp = StringConversions.moduleTypeGetTypePath(mod);
        var builtin: Null<String> = switch type {
            case { name: "EnumValue", pack: [] }: "Hx_Obj_VTable_go_haxe__hxenumvalue__hxenumvalue";
            case { name: "Enum", pack: [] }: "*Hx_Obj_go_haxe_hxenum";
            case { name: "Void", pack: [] }: "void";
            case { name: "GoInt", pack: ['go'] }: "int";
            case { name: "GoUInt", pack: ['go'] }: "uint";
            case { name: "Int8", pack: ['go'] }: "int8";
            case { name: "Int16", pack: ['go'] }: "int16";
            case { name: "Int", pack: [] } | { name: "Int32", pack: ['go'] }: "int32";
            case { name: "Int64", pack: ['go'] }: "int64";
            case { name: "UInt8", pack: ['go'] }: "uint8";
            case { name: "UInt16", pack: ['go'] }: "uint16";
            case { name: "UInt32", pack: ['go'] }: "uint32";
            case { name: "UInt64", pack: ['go'] }: "uint64";
            case { name: "Float", pack: [] } | { name: "Float64", pack: ['go'] }: "float64";
            case { name: "Bool", pack: [] }: "bool";
            case { name: "Single", pack: [] } | { name: "Float32", pack: ['go'] }: "float32";
            case { name: "Complex64", pack: ['go'] }: "complex64";
            case { name: "Complex128", pack: ['go'] }: "complex128";
            case { name: "String", pack: [] }: "string";
            case { name: "Byte", pack: ['go'] }: "byte";
            case { name: "Rune", pack: ['go'] }: "rune";
            case { name: "Class", pack: [] }: "*Hx_Obj_go_haxe_hxclass";
            case { name: "Rest", pack: ['haxe'] }: "HxArray[any]";
            case _: null;
        }

        if (builtin != null) {
            return builtin;
        }

        switch mod {
            case MTypedef({ meta: meta }): {
                for (m in meta) {
                    switch m.name {
                        case ":go.Type": return writeExternType(m, params);
                    }
                }

                return StringConversions.typePathTypedefName(tp);
            }

            case MClass({ meta: meta, flags: flags }): {
                for (m in meta) {
                    switch m.name {
                        case ":go.Type": return writeExternType(m, params);
                    }
                }

                return (asValue ? '' : '*') + StringConversions.typePathClassInstanceName(tp);
            }

            case MEnum({ meta: meta }): {
                for (m in meta) {
                    switch m.name {
                        case ":go.Type": return writeExternType(m, params);
                    }
                }

                return StringConversions.typePathEnumName(tp);
            }

            case MAbstract({ meta: meta }): {
                for (m in meta) {
                    switch m.name {
                        case ":go.Type": return writeExternType(m, params);
                    }
                }

                return StringConversions.typePathAbstractName(tp);
            }
        }

        return "any";
    }

    public function writeHxbType(type: HxbType, asValue: Bool = false): OutputBuffer {
        if (type == null) {
            return new OutputBuffer("any");
        }

        var norm = writer.context.normalize(type);
        var buf = new OutputBuffer(switch norm {
            case TVoid: "void";
            case TInt: "int32";
            case TFloat: "float64";
            case TBool: "bool";
            case TString: "string";
            case TAbstract({ pack: ['go'], name: 'Map' }, params): 'map[${writeHxbType(params[0])}]${writeHxbType(params[1])}';
            case TAbstract({ pack: ['go'], name: 'Pointer' }, params): '*${writeHxbType(params[0])}';
            case TAbstract({ pack: ['go'], name: 'Value' }, params): writeHxbType(params[0], true).toString();
            case TAbstract({ pack: ['go'], name: 'Result'}, params) | TEnum({ pack: ['go'], name: 'ResultKind'}, params): 'struct { Error ${writeHxbType(params[1])}; Result ${writeHxbType(params[0])} }';
            case TType({ pack: ['go'], name: 'Tuple'}, [TAnon(anon)]): {
                var fields = anon.fields.copy();
                fields.sort((a, b) -> Reflect.compare(a.name, b.name));

                'struct { ${fields.map(f -> '${StringConversions.toPascalCase(f.name)} ${writeHxbType(f.type)}').join('; ')} }';
            }
            case TAbstract({ pack: [], name: 'Null' }, params): 'HxNullable[${writeHxbType(params[0])}]';
            case TInst({ pack: [], name: 'Array' }, params) | TAbstract({ pack: ["haxe", "ds"], name: "Vector" }, params): {
                var elem = writeHxbType(params[0]).toString();
                arrayElemTypes.set(elem, true);
                'HxArray[${elem}]';
            }
            case TAbstract({ pack: ['go'], name: 'Slice' }, params): '[]${writeHxbType(params[0])}';
            case TAbstract({ pack: ['go'], name: 'GoArray' }, params): '[${writeHxbType(params[1])}]${writeHxbType(params[0])}';
            case TAbstract({ pack: ['go'], name: 'Chan' }, params): 'chan ${writeHxbType(params[0])}';
            case TAbstract({ pack: ['go'], name: 'SendChan' }, params): 'chan<- ${writeHxbType(params[0])}';
            case TAbstract({ pack: ['go'], name: 'ReceiveChan' }, params): '<-chan ${writeHxbType(params[0])}';
            case TAnon(anon): 'any'; // TODO: anon.stauts, aka openness?
            case TAbstract(tp, params) | TInst(tp, params) | TType(tp, params) | TEnum(tp, params): writeModuleType(tp, params, asValue);
            case TFun(params, ret): {
                var funcArgInfo = new ClassWriter(writer).writeFunctionArgs(norm, null);
                params = funcArgInfo.args;
                var displayArgs = params.map(arg -> '${arg.name} ${writer.types.writeHxbType(arg.t).toString()}').join(', ');
                'func(${displayArgs})${ret == TVoid ? '' : ' ${writeHxbType(ret)}'}';
            }
            case TEnumStatic(_): "*Hx_Obj_go_haxe_hxenum";
            case TClassStatic(_): "*Hx_Obj_go_haxe_hxclass";
            case TExprType({ expr: EConst(CInt(v, _)) }): v;
            case _: "any";
        });

        return buf;
    }

}
