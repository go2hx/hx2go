package hx2go.writers;

import hxb.Typed.HxbVar;
import hx2go.util.TypeHelper;
import hx2go.util.OutputBuffer;
import hxb.HxbModuleType.HxbClass;
import hxb.HxbClassField;
import hx2go.util.StringConversions;
import hxb.HxbType;
import hxb.flags.HxbClassFieldFlag;
import hxb.flags.HxbClassFlag;
import hxb.Typed.HxbTypedExpr;
import hx2go.normaliser.Normaliser;
import hx2go.normaliser.Normaliser.Normaliser.run;
import hxb.TypePath;
import hxb.Typed.HxbTypedExprDef;
import hxb.Typed.HxbFieldAccess;
import hx2go.normaliser.Scope;
import hx2go.util.ExprHelper;
import hx2go.util.ObjectFieldHelper;

class ClassWriter extends WriterImpl {

    public var externValues: Array<HxbClass> = [];

    public function writeExternInits(): OutputBuffer {
        var buf = new OutputBuffer();
        for (cls in externValues) {
            var goType = ObjectFieldHelper.readGoType(cls.meta);
            var statics = cls.statics.filter(f -> f.params.length == 0 && f.expr == null && !f.kind.match(KMethod(MethMacro)));
            if (goType == null || goType.prefix == "" || statics.length == 0) {
                continue;
            }

            for (imp in goType.imports) {
                writer.context.defineImportOnModule(writer.types.importTarget, imp);
            }

            buf.add('');
            buf.add('func init() {');
            buf.add('${StringConversions.typePathClassInstanceName(cls.path)}_RTTI.Hx_Field_getStaticFieldPtr = func(name string) any {', 1);
            buf.add('switch name {', 2);

            var used = [for (f in statics) f.name => true];
            for (f in statics) {
                var native = nativeName(f) ?? f.name;
                buf.add('case "${f.name}"${used.exists(native) ? "" : ', "$native"'}:', 2);
                buf.add('return ${externStaticValue(f, goType.prefix + (goType.pascalCase ? StringConversions.toPascalCase(native) : native))}', 3);
                used.set(native, true);
            }

            buf.add('}', 2);
            buf.add('return nil', 2);
            buf.add('}', 1);
            buf.add('}');
        }

        return buf;
    }

    function externStaticValue(f: HxbClassField, ref: String): String {
        var isConst = f.flags & HxbClassFieldFlag.CfFinal != 0;

        return switch f.type {
            case t if (isConst): '(${writer.types.writeHxbType(t)})($ref)';
            case _ if (f.kind.match(KVar(_, _))): '&$ref';
            case TFun(args, ret = TAbstract({ name: "Result", pack: ["go"] }, _)): packResults(args, ret, ["Result", "Error"], ref);
            case TFun(args, ret = TType({ name: "Tuple", pack: ["go"] }, _)) if (metaStrings(f, ":go.Tuple") != null): packResults(args, ret, metaStrings(f, ":go.Tuple").map(StringConversions.toPascalCase), ref);
            case _: ref;
        }
    }

    function packResults(args: Array<HxbFunArg>, ret: HxbType, results: Array<String>, ref: String): String {
        var params = [];
        var values = [];
        for (i in 0...args.length) {
            var rest = switch args[i].t {
                case TAbstract({ name: "Rest", pack: ["haxe"] }, [t]): t;
                case _: null;
            }

            params.push('p$i ${rest == null ? "" : "..."}${writer.types.writeHxbType(rest ?? args[i].t)}');
            values.push('p$i${rest == null ? "" : "..."}');
        }

        return 'func(${params.join(", ")}) (r ${writer.types.writeHxbType(ret)}) { ${results.map(n -> 'r.$n').join(", ")} = $ref(${values.join(", ")}); return }';
    }

    public function classMeta(cls: HxbClass): String {
        var fields: Array<{ name: String, meta: Array<hxb.Ast.HxbMetaEntry> }> =
            cls.fields.map(f -> { name: f.name, meta: f.meta });
        if (cls.constructor != null) {
            fields.push({ name: "_", meta: cls.constructor.meta });
        }

        var statics = cls.statics.map(f -> { name: f.name, meta: f.meta });

        var meta = MetaWriter.build(cls.meta, fields, statics);
        return meta == null ? "nil" : writer.exprs.writeExpr(meta).toString();
    }

    public function ensureBody(expr: HxbTypedExpr): HxbTypedExpr {
        return switch expr.expr {
            case TBlock(_): expr;
            case _: new HxbTypedExpr(TBlock([ expr ]), null, null);
        }
    }

    public function writeClass(cls: HxbClass): OutputBuffer {
        writer.context.resolve({ pack: ['go', 'haxe'], name: "HxClass", moduleName: "HxClass" });

        var buf = new OutputBuffer();

        if (cls.flags & HxbClassFlag.CExtern != 0 || writer.context.isGenericTemplate(cls)) {
            // write RTTI
            buf.add('');
            buf.add('var ${StringConversions.typePathClassInstanceName(cls.path)}_RTTI = Hx_Obj_go_haxe_hxclass_CreateInstance(');
            buf.add('"${MetaWriter.nativeName(cls.meta) ?? cls.path.dotPath()}",', 1);
            buf.add('HxMakeArray[string](${cls.statics.filter(shouldGenVar).map(f -> '"${nativeName(f) ?? f.name}"').join(", ")}),', 1);
            buf.add('HxMakeArray[string](),', 1);
            buf.add('nil,', 1);
            buf.add('HxMakeArray[*Hx_Obj_go_haxe_hxclass](),', 1);
            buf.add('func (params HxArray[any]) any {', 1);
            buf.add('panic("Cannot dynamically create instance of extern class")', 2);
            buf.add('},', 1);
            buf.add('func () any {', 1);
            buf.add('panic("Cannot dynamically create instance of extern class")', 2);
            buf.add('},', 1);
            buf.add('nil,', 1);
            buf.addBuffer(writeStaticFieldPtrClosure(cls), 1, false);
            buf.addInline(',\n');
            buf.add(')');

            return buf;
        }

        var fields: Map<String, HxbClassField> = [];
        var fieldOrder: Array<String> = [];
        var vtables: Array<String> = [];
        var current: HxbClass = cls;
        var hasInterfaces: Map<String, Bool> = [];
        var dynMethods: Array<{ inst: HxbClass, field: HxbClassField }> = [];
        var canOmitVTable: Bool = writer.context.omitVTable(cls);
        var isInterface = cls.flags & HxbClassFlag.CInterface != 0;
        var fieldNames: Array<String> = [];
        var firstSuper: Null<HxbClass> = null;
        var externFields: Map<String, String> = [];

        while (current != null) {
            for (f in current.fields) {
                if (current.flags & HxbClassFlag.CExtern != 0 && !externFields.exists(f.name)) {
                    externFields.set(f.name, nativeName(f) ?? f.name);
                }

                if (fields.exists(f.name)) {
                    continue;
                }

                if (shouldGenVar(f) && !fieldNames.contains(f.name)) {
                    fieldNames.push(f.name);
                }

                if (!f.kind.match(KMethod(_))) {
                    continue;
                }

                if (f.kind.match(KMethod(MethDynamic))) {
                    dynMethods.push({ inst: current, field: f });
                }

                fieldOrder.push(f.name);
                fields.set(f.name, f);
            }

            if (current?.superClass?.t == null) {
                break;
            }

            var mod = writer.context.resolve(current.superClass.t);

            current = switch mod {
                case MClass(x): x;
                case _: null;
            }

            if (current == null) {
                break;
            }

            var isExtern = (current.flags & HxbClassFlag.CExtern) != 0;

            if (firstSuper == null) {
                firstSuper = current;
            }

            var queue = [].concat(current.interfaces);
            while (queue.length != 0) {
                var iface = queue.shift();
                var dot = iface.t.dotPath();
                if (hasInterfaces.exists(dot)) {
                    continue;
                }

                hasInterfaces.set(dot, true);

                var ifacem = switch writer.context.resolve(iface.t) {
                    case MClass(x): x;
                    case _: null;
                }

                if (ifacem != null) {
                    queue = queue.concat(ifacem.interfaces);
                }

                vtables.push('obj.${StringConversions.typePathClassInstanceName(current.path)}.${writer.context.resolvedInstanceName(iface.t)}.VTable = obj');
            }

            if (!isExtern) {
                vtables.push('obj.${StringConversions.typePathClassInstanceName(current.path)}.VTable = obj');
            }
        }

        var vt = StringConversions.typePathClassVTableName(cls.path);

        buf.add('');
        buf.add('func Hx_ClassInit_$vt() {');
        if (cls.init != null) {
            var initExpr = ensureBody(cls.init.expr.expr);
            Normaliser.run(initExpr, {}, writer.context);
            buf.addBuffer(writer.exprs.writeExpr(initExpr, true), 1);
        }
        buf.add('}');

        buf.add('');
        buf.add('func Hx_StaticInit_$vt() {');
        for (f in cls.statics) {
            if (f.expr?.expr == null || !isEmittedStaticVar(f, cls)) continue;
            var sfName = StringConversions.typePathStaticFieldName(f.name, cls.path);
            buf.add('$sfName = Hx_Init_$sfName()', 1);
        }
        buf.add('}');

        if (!canOmitVTable) {
            buf.add('');
            buf.add('type ${StringConversions.typePathClassVTableName(cls.path)} interface {');

            if (isInterface) {
                var queue = cls.interfaces.copy();
                var visited: Map<String, Bool> = [];
                while (queue.length > 0) {
                    var iface = queue.shift();
                    var key = iface.t.dotPath();
                    if (visited.exists(key)) continue;
                    visited.set(key, true);
                    var mod = writer.context.resolve(iface.t);
                    switch mod {
                        case MClass(x):
                            for (f in x.fields) {
                                if (f.kind.match(KMethod(_)) && !fields.exists(f.name)) {
                                    fieldOrder.push(f.name);
                                    fields.set(f.name, f);
                                }
                            }
                            queue = queue.concat(x.interfaces);
                        case _:
                    }
                }
            }

            for (name in fieldOrder) {
                var f = fields[name];
                if (f.flags & (HxbClassFieldFlag.CfExtern | HxbClassFieldFlag.CfGeneric) != 0 || externFields.exists(f.name)) {
                    continue;
                }

                var vBuf = new OutputBuffer();
                var fTypes = writeFunctionArgs(f.type,f);
                
                vBuf.addInline('${StringConversions.nameToFieldName(f.name)}(');
                vBuf.addBufferInline(fTypes.buf);
                vBuf.addInline(')');

                if (fTypes.returnType != TVoid) {
                    vBuf.addInline(' ');
                    vBuf.addBufferInline(writer.types.writeHxbType(fTypes.returnType));
                }

                buf.addBuffer(vBuf, 1);
            }

            buf.add('Hx_Field__RTTI() *Hx_Obj_go_haxe_hxclass', 1);
            buf.add('}');
        }

        buf.add('');

        buf.add('type ${StringConversions.typePathClassInstanceName(cls.path)} struct {');

        if (cls.superClass != null) {
            buf.add(writer.types.writeModuleType(cls.superClass.t, cls.superClass.params, true), 1);
        }

        var queue =  cls.interfaces.filter(i -> !hasInterfaces.exists(i.t.dotPath()));
        while (queue.length != 0) {
            var iface = queue.shift();
            if (hasInterfaces.exists(iface.t.dotPath())) continue;
            var ifName = writer.context.resolvedInstanceName(iface.t);
            hasInterfaces.set(iface.t.dotPath(), true);

            var ifacem = switch writer.context.resolve(iface.t) {
                case MClass(x): x;
                case _: null;
            }

            if (ifacem != null) {
                queue = queue.concat(ifacem.interfaces.filter(i -> !hasInterfaces.exists(i.t.dotPath())));
            }

            buf.add(ifName, 1);

            vtables.push('obj.${ifName}.VTable = obj');
        }

        if (!canOmitVTable) {
            var tag = "";
            if (cls.meta != null) {
                for (m in cls.meta) {
                    switch m.name {
                        case ":go.VTableTag" | ":vtableTag" | "go.VTableTag" | "vtableTag":
                            if (m.params != null && m.params.length > 0) {
                                switch m.params[0].expr {
                                    case EConst(CString(s, _)):
                                        tag = " " + s;
                                    default:
                                }
                            }
                        default:
                    }
                }
            }
            buf.add('VTable ${StringConversions.typePathClassVTableName(cls.path)} `json:"-" xml:"-" yaml:"-" gorm:"-:all"$tag`', 1);
        }

        for (f in cls.fields) {
            var fRes: { name: String, type: HxbType } = switch f.kind {
                case _ if (!shouldGenVar(f)): continue;
                case KVar(_): { name: StringConversions.nameToFieldName(f.name), type: f.type };
                case KMethod(MethDynamic) if (!ancestorHasDynamic(cls, f.name)): 
                    { name: StringConversions.nameToFieldName(f.name) + "_Dyn", type: f.type };
                case _: continue;
            }

            var tag: Null<String> = null;
            if (f.meta != null) {
                for (m in f.meta) {
                    switch m.name {
                        case ":go.Tag" | ":tag" | "go.Tag" | "tag":
                            if (m.params != null && m.params.length > 0) {
                                switch m.params[0].expr {
                                    case EConst(CString(s, _)):
                                        tag = s;
                                    case _:
                                }
                            }
                        case _:
                    }
                }
            }

            var typeBuf = writer.types.writeHxbType(fRes.type);

            var vBuf = new OutputBuffer();
            vBuf.addInline(fRes.name);
            vBuf.addInline(' ');
            vBuf.addBufferInline(typeBuf);
            if (tag != null && tag != "") {
                if (tag.indexOf("`") == -1) {
                    vBuf.addInline(' `$tag`');
                } else {
                    vBuf.addInline(' $tag');
                }
            }
            buf.addBuffer(vBuf, 1);
        }

        buf.add('}');

        if (!isInterface) {
            var ctor = cls.constructor != null ? writeFunctionArgs(cls.constructor.type, cls.constructor) : {
                buf: new OutputBuffer(),
                returnType: TVoid,
                args: [],
                wrapperStart: new OutputBuffer(),
                wrapperEnd: new OutputBuffer()
            };

            buf.add('');
            buf.add('func ${StringConversions.typePathClassInstanceName(cls.path)}_CreateEmptyInstance() *${StringConversions.typePathClassInstanceName(cls.path)} {');
            buf.add('obj := &${StringConversions.typePathClassInstanceName(cls.path)}{}', 1);

            if (cls.superClass != null) {
                var superClassMod = writer.context.resolve(cls.superClass.t);
                if (superClassMod != null) {
                    switch superClassMod {
                        case MClass(x):
                            if (x.flags & HxbClassFlag.CExtern == 0) {
                                buf.add('obj.${writer.context.resolvedInstanceName(cls.superClass.t)} = *${writer.context.resolvedInstanceName(cls.superClass.t)}_CreateEmptyInstance()', 1);
                            }
                        case _:
                    }
                }
            }

            if (!canOmitVTable) {
                buf.add('obj.VTable = obj', 1);
            }

            for (f in dynMethods) {
                if (f.field.expr?.expr == null) {
                    trace('warning, null field: ' + f);
                    continue;
                }

                var signature = writeFunctionArgs(f.field.type, f.field);
                var ret = signature.returnType == TVoid ? "" : writer.types.writeHxbType(signature.returnType).toString();
                
                var receiver = f.inst.path.dotPath() == cls.path.dotPath()
                    ? "obj" : '&obj.${StringConversions.typePathClassInstanceName(f.inst.path)}';
                buf.add('{', 1);
                var boundName = "_hx_dyn_receiver";
                while (Lambda.exists(signature.args, a -> a.name == boundName)) boundName = "_" + boundName;
                buf.add('$boundName := $receiver', 2);
                buf.add('obj.${StringConversions.nameToFieldName(f.field.name)}_Dyn = func(${signature.buf}) $ret {', 2);
                buf.add('this := $boundName; _ = this', 3);
                buf.addBuffer(signature.wrapperStart, 3);
                buf.addBuffer(writer.exprs.writeExpr(f.field.expr.expr, true), 3);
                buf.addBuffer(signature.wrapperEnd, 3);
                buf.add('}', 2);
                buf.add('}', 1);
            }

            for (v in vtables) {
                buf.add(v, 1);
            }

			// Initialize fields to correct initial values in order to _CreateEmptyInstance()
            // This ensures that string fields are initialized to HxStringNull
			for (f in cls.fields.filter(f -> f.kind.match(KVar(_)) && shouldGenVar(f) )) {
				buf.add('obj.${StringConversions.nameToFieldName(f.name)} = HxDefault[${writer.types.writeHxbType(f.type)}]()', 1);
			}

            buf.add('return obj', 1);
            buf.add('}');

            buf.add('');
            var instanceName = "obj";
            var argNames = ctor.args.map(a -> a.name);
            while (argNames.contains(instanceName)) instanceName = "_" + instanceName;
            buf.add('func ${StringConversions.typePathClassInstanceName(cls.path)}_CreateInstance(${ctor.buf.toString()}) *${StringConversions.typePathClassInstanceName(cls.path)} {');
            buf.add('$instanceName := ${StringConversions.typePathClassInstanceName(cls.path)}_CreateEmptyInstance()', 1);

            var fieldInits = cls.fields.filter(f -> f.kind.match(KVar(_)) && shouldGenVar(f) && f.expr?.expr != null);
            var needsHxNew = cls.constructor?.expr != null || fieldInits.length > 0;

            if (needsHxNew) {
                buf.add('$instanceName.Hx_New(${argNames.join(", ")})', 1);
            }

            buf.add('return $instanceName', 1);
            buf.add('}');

            if (needsHxNew) {
                buf.add('');
                buf.add('func (this *${StringConversions.typePathClassInstanceName(cls.path)}) Hx_New(${ctor.buf.toString()}) {');
                buf.addBufferInline(ctor.wrapperStart);
                for (f in fieldInits) {
                    var einit = ensureBody(new HxbTypedExpr(TBinop(OpAssign, new HxbTypedExpr(TField(new HxbTypedExpr(TConst(TThis), null, null), FInstance(cls.path, [], { owner: cls.path, kind: null, name: StringConversions.nameToFieldName(f.name), depth: 0 })), null, null), hx2go.normaliser.ExprCopy.copy(f.expr.expr)), null, null));
                    Normaliser.run(einit, {}, writer.context);

                    buf.addBuffer(writer.exprs.writeExpr(einit), 1);
                }

                // _CreateEmptyInstance() above initializes all fields to correct initial values

                if (cls.constructor?.expr != null) {
                    buf.addBuffer(writer.exprs.writeExpr(cls.constructor.expr.expr, true), 1);
                    buf.add('');
                }

                buf.addBufferInline(ctor.wrapperEnd);
                buf.add('}');
            }

            buf.add('');

            buf.add('var ${StringConversions.typePathClassInstanceName(cls.path)}_RTTI = Hx_Obj_go_haxe_hxclass_CreateInstance(');
            buf.add('"${cls.path.dotPath()}",', 1);
            buf.add('HxMakeArray[string](${cls.statics.filter(shouldGenVar).map(f -> '"${f.name}"').join(", ")}),', 1);
            buf.add('HxMakeArray[string](${fieldNames.map(f -> '"${f}"').join(", ")}),', 1);
            buf.add('${firstSuper != null ? '${StringConversions.typePathClassInstanceName(firstSuper.path)}_RTTI' : 'nil'},', 1);
            buf.add('HxMakeArray[*Hx_Obj_go_haxe_hxclass](${cls.interfaces.map(i -> '${writer.context.resolvedInstanceName(i.t)}_RTTI').join(", ")}),', 1);
            // Constructor functions may refer back to this or another RTTI.
            // Populate them after package variables are initialized.
            buf.add('nil, nil,', 1);
            buf.add('${classMeta(cls)},', 1);
            // defered init for getStaticFieldPtr
            buf.add('nil,', 1);
            buf.addInline(')\n');
            var rtti = '${StringConversions.typePathClassInstanceName(cls.path)}_RTTI';
            var ctorCallArgs = [ for (i in 0...ctor.args.length) 'HxConvert[${writer.types.writeHxbType(ctor.args[i].t).toString()}](params.Get(${i}))' ];
            buf.add('func init() {');
            buf.add('$rtti.Hx_Field_createInstance = func (params HxArray[any]) any {', 1);
            buf.add('return ${StringConversions.typePathClassInstanceName(cls.path)}_CreateInstance(${ctorCallArgs.join(", ")})', 2);
            buf.add('}', 1);
            buf.add('$rtti.Hx_Field_createEmptyInstance = func () any {', 1);
            buf.add('return ${StringConversions.typePathClassInstanceName(cls.path)}_CreateEmptyInstance()', 2);
            buf.add('}', 1);
            if (cls.statics.length > 0) {
                buf.addInline('\t$rtti.Hx_Field_getStaticFieldPtr = ');
                buf.addBuffer(writeStaticFieldPtrClosure(cls), 1, false);
                buf.addInline('\n');
            }
            buf.add('}');

            buf.add('');
            buf.add('func (this *${StringConversions.typePathClassInstanceName(cls.path)}) Hx_Field__RTTI() *Hx_Obj_go_haxe_hxclass {');
            buf.add('return ${StringConversions.typePathClassInstanceName(cls.path)}_RTTI', 1);
            buf.add('}');

            var instanceName = StringConversions.typePathClassInstanceName(cls.path);
            buf.add('');
            buf.add('func (this *$instanceName) Hx_As_$instanceName() *$instanceName {');
            buf.add('return this', 1);
            buf.add('}');

            for (f in cls.fields.filter(f -> f.kind.match(KMethod(_)))) {
                var res = writeMemberClassField(f, cls, externFields.get(f.name));
                if (res.isEmpty()) {
                    continue;
                }

                buf.addBuffer(res);
            }
        } else {
            buf.add('');
            buf.add('var ${StringConversions.typePathClassInstanceName(cls.path)}_RTTI = Hx_Obj_go_haxe_hxclass_CreateInstance(');
            buf.add('"${MetaWriter.nativeName(cls.meta) ?? cls.path.dotPath()}",', 1);
            buf.add('HxMakeArray[string](${cls.statics.filter(shouldGenVar).map(f -> '"${nativeName(f) ?? f.name}"').join(", ")}),', 1);
            buf.add('HxMakeArray[string](${fieldNames.map(f -> '"${f}"').join(", ")}),', 1);
            buf.add('nil,', 1);
            buf.add('HxMakeArray[*Hx_Obj_go_haxe_hxclass](${cls.interfaces.map(i -> '${writer.context.resolvedInstanceName(i.t)}_RTTI').join(", ")}),', 1);
            buf.add('func (params HxArray[any]) any {', 1);
            buf.add('return nil', 2);
            buf.add('},', 1);
            buf.add('func () any {', 1);
            buf.add('return nil', 2);
            buf.add('},', 1);
            buf.add('${classMeta(cls)},', 1);
            buf.addBuffer(writeStaticFieldPtrClosure(cls), 1, false);
            buf.addInline(',\n');
            buf.add(')');
        }

        for (f in cls.statics) {
            var res = writeStaticClassField(f, cls);
            if (res.isEmpty()) {
                continue;
            }

            buf.addBuffer(res);
        }

        return buf;
    }

    function ancestorHasDynamic(cls: HxbClass, name: String): Bool {
        var sup = cls.superClass;
        while (sup != null) {
            var supCls = switch writer.context.resolve(sup.t) {
                case MClass(c): c;
                case _: return false;
            }

            if (supCls.fields.filter(f -> f.name == name && f.kind.match(KMethod(MethDynamic))).length != 0) {
                return true;
            }

            sup = supCls.superClass;
        }

        return false;
    }

    public function writeStaticFieldPtrClosure(cls: HxbClass): OutputBuffer {
        var buf = new OutputBuffer();
        var isExternCls = cls.flags & HxbClassFlag.CExtern != 0;

        buf.addInline('func (name string) any {');

        if (!isExternCls) {
            var cases: Array<{ name: String, expr: String }> = [];

            for (f in cls.statics) {
                if (f.flags & HxbClassFieldFlag.CfExtern != 0) continue;
                if (f.flags & HxbClassFieldFlag.CfGeneric != 0) continue;

                var sfName = StringConversions.typePathStaticFieldName(f.name, cls.path);

                switch f.kind {
                    case KVar(_, _):
                        if (!shouldGenVar(f)) continue;
                        // package var exists -> return its address (settable)
                        cases.push({ name: nativeName(f) ?? f.name, expr: '&$sfName' });
                    case KMethod(_):
                        if (f.expr == null) continue; // abstract, no func emitted
                        // return the func value directly
                        cases.push({ name: nativeName(f) ?? f.name, expr: sfName });
                }
            }

            if (cases.length > 0) {
                buf.add('switch name {', 1);
                for (c in cases) {
                    buf.add('case "${c.name}":', 1);
                    buf.add('return ${c.expr}', 2);
                }
                buf.add('}', 1);
            }
        } else if (cls.path.dotPath() == "String") { // apparently only case
            buf.add('if name == "fromCharCode" { return Hx_Field_go_haxe_hxstring_fromCharCode }', 1);
        }

        buf.add('return nil', 1);
        buf.addInline('}');

        return buf;
    }

    public function appendThis(t: HxbType, c: HxbClass): HxbType {
        return switch t {
            case TFun(args, ret): TFun([({
                name: "this",
                opt: false,
                t: TInst(c.path, [])
            } : HxbFunArg)].concat(args), ret);
            case _: t;
        }
    }

    public function writeStaticClassField(field: HxbClassField, cls: HxbClass): OutputBuffer {
        if (field.flags & HxbClassFieldFlag.CfExtern != 0 && metaStrings(field, ":go.WasmImport") == null) {
            return new OutputBuffer();
        }

        if (field.flags & HxbClassFieldFlag.CfGeneric != 0) {
            return new OutputBuffer();
        }

        return switch field.kind {
            case KMethod(kind): writeStaticClassFunction(field, kind, cls);
            case KVar(read, write): writeStaticClassVar(field, read, write, cls);
        }
    }

    public function writeMemberClassField(field: HxbClassField, cls: HxbClass, ?externName: String): OutputBuffer {
        if (field.flags & HxbClassFieldFlag.CfGeneric != 0) {
            return new OutputBuffer();
        }

        return switch field.kind {
            case KMethod(kind): writeMemberClassFunction(field, kind, cls, externName);
            case KVar(read, write): writeMemberClassVar(field, read, write, cls);
        }
    }

    public static final defaultArgSuffix = "__isOptional";

	public function writeFunctionArgs(type:HxbType, field:HxbClassField):{
		buf:OutputBuffer,
		returnType:HxbType,
		args:Array<HxbFunArg>,
		wrapperStart:OutputBuffer,
		wrapperEnd:OutputBuffer
	} {
		var wrapperStart = new OutputBuffer();
		var wrapperEnd = new OutputBuffer();
		var haveDefaultArgs = false;
		var wrapperArgs:Array<HxbFunArg> = [];

		var buf = new OutputBuffer();
		var fArgs:Array<HxbFunArg> = [];
		var ret:HxbType = TVoid;

		var tfArgs: Array<hxb.Typed.HxbTFuncArg> = null;
		if (field?.expr?.expr?.expr != null) {
			switch field.expr.expr.expr {
				case TFunction(tf): tfArgs = tf.args;
				case _:
			}
		}

		switch type {
			case TFun(args, returnType):
				var blankParam = hx2go.util.ReservedNames.sanitise("_");
				for (idx in 0...args.length) {
					var arg = args[idx];
					var v = (tfArgs != null && tfArgs[idx] != null) ? tfArgs[idx].v : null;
					if (v != null && (arg.name == null || arg.name == "" || arg.name == blankParam)) {
						if (v.name == "_") v.name = '_hx_blank$idx';
						arg.name = v.name;
					}
					var name = (arg.name != null && arg.name != "") ? arg.name : '_hx_carg$idx';
					var wrapperArg = new HxbFunArg(name, arg.opt, arg.t);

					if (arg.opt) {
						haveDefaultArgs = true;
						wrapperArg.name = wrapperArg.name + defaultArgSuffix;
						wrapperArg.t = TDynamic(wrapperArg.t);
					}
					wrapperArgs.push(wrapperArg);

					buf.addInline('${wrapperArgs[idx].name} ${writer.types.writeHxbType(wrapperArgs[idx].t)}'); // TODO: optional args

					if (idx < args.length - 1) {
						buf.addInline(', ');
					}

					fArgs.push(arg);
				}

				ret = returnType;

				if (haveDefaultArgs && field != null) {
					wrapperStart.addInline('{\n');
					wrapperEnd.addInline('\n}');
					if (field?.expr?.expr?.expr != null) {
						switch field.expr.expr.expr {
							case TFunction(tf):
								for (idx in 0...fArgs.length) {
									var warg = wrapperArgs[idx];
									var oarg = fArgs[idx];
									if (oarg.opt) {
									if (tf.args[idx] != null) {
                                        if (oarg.name == "") {
                                            oarg.name = tf.args[idx].v.name;
                                        }
                                        oarg.t = tf.args[idx].v.type;
									}
                                        wrapperStart.addInline('${oarg.name} := HxDefault[${writer.types.writeHxbType(oarg.t)}]()\n_ = ${oarg.name}\n');
                                        wrapperStart.addInline('\nif (${warg.name} != nil) {\n ');
                                        wrapperStart.addInline('    ${oarg.name} = HxConvert[${writer.types.writeHxbType(oarg.t)}](${warg.name})\n');
                                        wrapperStart.addInline('} else {\n');
                                        if (tf.args[idx]?.value != null) {
                                            var rhs = writer.exprs.writeExpr(tf.args[idx].value, false).toString();
                                            wrapperStart.addInline('${handleDefaultAssignment(oarg.name, rhs, oarg.t, tf.args[idx].value)}\n');
                                        }
                                        wrapperStart.addInline('}\n');
									}
								}
							case _:
						}
					}
				}
			case _:
		}

		return {
			buf: buf,
			returnType: ret,
			args: wrapperArgs,
			wrapperStart: wrapperStart,
			wrapperEnd: wrapperEnd
		};
	}

	function handleDefaultAssignment(oargName:String, value:String, oargType:HxbType, ?valueExpr:HxbTypedExpr):String {
		switch (oargType) {
			case TAbstract({name: "Null", pack: [], moduleName: mName}, [inner]):
				// Null<T> types are handled by pass DefaultArgs.hx
                return  ""; // If required, might be: '${oargName} = HxConvert[${writer.types.writeHxbType(oargType)}](${value})';
			case _:
                if (valueExpr?.expr.match(TBlock(_))) {
                    return value;
                }
				if ((oargType.match(TType(_, _)) || hx2go.normaliser.Semantics.isFloatType(writer.context, oargType) || hx2go.normaliser.Semantics.isIntegerType(writer.context, oargType)) && isNumericConstExpr(valueExpr)) {
					return '${oargName} = ${writer.types.writeHxbType(oargType)}(${value})';
				}
				return '${oargName} = ${value}';
		}
	}

	static function isNumericConstExpr(e: HxbTypedExpr): Bool {
		if (e == null) return false;
		return switch e.expr {
			case TConst(TInt(_) | TFloat(_)): true;
			case TCast(inner, _) | TParenthesis(inner) | TMeta(_, inner) | TUnop(_, _, inner): isNumericConstExpr(inner);
			case _: false;
		}
	}

    public function writeStaticClassFunction(field: HxbClassField, kind: HxbMethodKind, cls: HxbClass): OutputBuffer {
        var buf = new OutputBuffer();
        var fTypes = writeFunctionArgs(field.type,field);
        var name = StringConversions.typePathStaticFieldName(field.name, cls.path);

        var wasmImport = metaStrings(field, ":go.WasmImport");
        if (wasmImport != null) {
            buf.add("");
            buf.add('//go:wasmimport ${wasmImport.join(" ")}');
            buf.addInline('func $name(');
            buf.addBufferInline(fTypes.buf);
            buf.addInline(')');
            if (fTypes.returnType != TVoid) {
                buf.addInline(' ');
                buf.addBufferInline(writer.types.writeHxbType(fTypes.returnType));
            }
            return buf;
        }

        if (field.flags & HxbClassFieldFlag.CfExtern != 0 || (cls.flags & HxbClassFlag.CExtern != 0)) {
            return buf;
        }

        if (field.expr == null) {
            return buf;
        }

        buf.add("");

        var wasmExport = metaStrings(field, ":go.WasmExport");
        if (wasmExport != null) {
            buf.add('//go:wasmexport ${wasmExport[0]}');
        }
        
        if (kind == MethDynamic) {
            buf.addInline('var ${StringConversions.typePathStaticFieldName(field.name, cls.path)} = func (');
            buf.addBufferInline(fTypes.buf);
            buf.addInline(') ');
        } else {
            shouldGoPragma(field, buf);
            buf.addInline('func ${StringConversions.typePathStaticFieldName(field.name, cls.path)}(');
            buf.addBufferInline(fTypes.buf);
            buf.addInline(') ');
        }

        if (fTypes.returnType != TVoid) {
            buf.addBufferInline(writer.types.writeHxbType(fTypes.returnType));
            buf.addInline(' ');
        }

        if (field.expr?.expr != null) {
            buf.addBufferInline(fTypes.wrapperStart);
            buf.addBufferInline(writer.exprs.writeExpr(field.expr.expr, true));
            buf.addBufferInline(fTypes.wrapperEnd);
        }
        // allow empty block to work with non void return func
        else if (fTypes.returnType != TVoid) buf.addInline('{ panic("abstract method: ${field.name}") }');
        else buf.addInline("{}");

        return buf;
    }

    public function shouldGoPragma(field:HxbClassField, buf:OutputBuffer) {
        var list = field.meta.filter(m -> m.name == ":go.Pragma");
        if (list.length == 0) {
            return;
        }
        for (m in list) {
            for (param in m.params) {
                switch param.expr {
                    case EConst(CString(s, _)): buf.add('//go:$s');
                    case _: throw "@:go.Pragma parameters must be String constants";
                }
            }
        }
    }

    public function shouldGenVar(field: HxbClassField): Bool {
        return switch field.kind {
            case KVar(AccCall, AccNormal | AccNo) | KVar(AccNormal | AccNo, AccCall): true;
            case KVar(AccCall, _) | KVar(_, AccCall): field.meta.filter(m -> m.name == ":isVar").length != 0;
            case _: true;
        }
    }

    public function isEmittedStaticVar(f: HxbClassField, cls: HxbClass): Bool {
        return f.kind.match(KVar(_, _))
        && f.flags & HxbClassFieldFlag.CfExtern == 0
        && f.flags & HxbClassFieldFlag.CfGeneric == 0
        && cls.flags & HxbClassFlag.CExtern == 0
        && shouldGenVar(f);
    }

    function metaStrings(field: HxbClassField, metaName: String): Null<Array<String>> {
        var meta = field.meta.filter(m -> m.name == metaName)[0];
        if (meta == null) return null;

        return [for (e in meta.params) switch e.expr {
            case EConst(CString(s, _)): s;
            case _: throw '$metaName parameters must be strings';
        }];
    }
    
    public function writeStaticClassVar(field: HxbClassField, read: HxbVarAccess, write: HxbVarAccess, cls: HxbClass): OutputBuffer {
        var buf = new OutputBuffer();
        if (!isEmittedStaticVar(field, cls)) {
            return buf;
        }

        var sfName = StringConversions.typePathStaticFieldName(field.name, cls.path);
        var t = writer.types.writeHxbType(field.type);

        buf.add("");
        buf.addInline('var $sfName $t');

        if (field.expr?.expr != null) {
            var initExpr = ensureBody(new HxbTypedExpr(TReturn(field.expr.expr), null, null));
            Normaliser.run(initExpr, {}, writer.context);

            buf.add('');
            buf.addInline('func Hx_Init_$sfName() $t ');
            buf.addBufferInline(writer.exprs.writeExpr(initExpr, true));
        } else if (t.toString() == "string") {
            buf.addInline(' = HxDefault[$t]()');
        }

        return buf;
    }

    public function writeMemberClassFunction(field: HxbClassField, kind: HxbMethodKind, cls: HxbClass, ?externName: String): OutputBuffer {
        var buf = new OutputBuffer();
        var fTypes = writeFunctionArgs(field.type, field);

        if (field.flags & HxbClassFieldFlag.CfExtern != 0 || (cls.flags & HxbClassFlag.CExtern != 0)) {
            return buf;
        }

        buf.add("");
        buf.addInline('func (this *${StringConversions.typePathClassInstanceName(cls.path)}) ${externName ?? StringConversions.nameToFieldName(field.name)}(');
        buf.addBufferInline(fTypes.buf);
        buf.addInline(') ');

        if (fTypes.returnType != TVoid) {
            buf.addBufferInline(writer.types.writeHxbType(fTypes.returnType));
            buf.addInline(' ');
        }

        if (kind == MethDynamic) {
            buf.add('{');
            if (fTypes.returnType != TVoid) buf.add("return ", 1, false);
            buf.add('this.${StringConversions.nameToFieldName(field.name)}_Dyn(${fTypes.args.map(a -> a.name).join(", ")})', fTypes.returnType != TVoid ? 0 : 1);
            buf.addInline('}');
        } else {
            if (field.expr?.expr != null) {
                buf.addBufferInline(fTypes.wrapperStart);
                buf.addBufferInline(writer.exprs.writeExpr(field.expr.expr, true));
                buf.addBufferInline(fTypes.wrapperEnd);
            }
            // allow empty block to work with non void return func
            else if (fTypes.returnType != TVoid) buf.addInline('{ panic("abstract method: ${field.name}") }');
            else buf.addInline("{}");
        }

        var native = nativeName(field);
        if (externName == null && native != null && native != field.name && ~/^[A-Za-z_][A-Za-z0-9_]*$/.match(native)) {
            var isVoid = fTypes.returnType == TVoid;
            buf.add("");
            buf.add("");
            buf.addInline('func (this *${StringConversions.typePathClassInstanceName(cls.path)}) ${StringConversions.nameToFieldName(native)}(');
            buf.addBufferInline(fTypes.buf);
            buf.addInline(') ');
            if (!isVoid) buf.addBufferInline(writer.types.writeHxbType(fTypes.returnType));
            buf.addInline(' { ${isVoid ? "" : "return "}this.VTable.${StringConversions.nameToFieldName(field.name)}(${fTypes.args.map(a -> a.name).join(", ")}) }');
        }

        if (field.meta.filter(m -> m.name == ":go.Export").length != 0) {
            var bbuf = new OutputBuffer();

            var isTuple = false;
            var tupleTypes = [];
            var tupleNames = [];

            switch fTypes.returnType {
                case TType({ name: "Tuple", pack: ["go"] }, [TAnon(anon)]): {
                    isTuple = true;

                    var tupleMeta = field.meta.filter(m -> m.name == ":go.Tuple")[0];
                    if (tupleMeta == null) {
                        throw "Tuple type missing @:go.Tuple metadata, required when used with @:go.Export";
                    }

                    for (e in tupleMeta.params) {
                        var name = switch e.expr {
                            case EConst(CString(s, _)): s;
                            case _: throw "Tuple type metadata must be a string";
                        }

                        var m = anon.fields.filter(f -> f.name == name)[0];
                        if (m == null) {
                            throw "Tuple type metadata must match a field in the tuple";
                        }

                        tupleTypes.push(m.type);
                        tupleNames.push(name);
                    }

                    bbuf.add('_v := this.VTable.${StringConversions.nameToFieldName(field.name)}(${fTypes.args.map(a -> a.name).join(", ")})');
                    bbuf.addInline('return ${tupleNames.map(t -> '_v.${StringConversions.toPascalCase(t)}').join(', ')}');
                }

                case TVoid: {
                    bbuf.addInline('this.VTable.${StringConversions.nameToFieldName(field.name)}(${fTypes.args.map(a -> a.name).join(", ")})');
                }

                case _: {
                    bbuf.addInline('return this.VTable.${StringConversions.nameToFieldName(field.name)}(${fTypes.args.map(a -> a.name).join(", ")})');
                }
            }

            buf.add("");
            buf.add("");
            buf.addInline('func (this *${StringConversions.typePathClassInstanceName(cls.path)}) ${nativeName(field) ?? StringConversions.toPascalCase(field.name)}(');
            buf.addBufferInline(fTypes.buf);
            buf.addInline(') ');

            if (fTypes.returnType != TVoid) {
                if (!isTuple) buf.addBufferInline(writer.types.writeHxbType(fTypes.returnType));
                else buf.addInline('(${tupleTypes.map(t -> writer.types.writeHxbType(t)).join(', ')})');

                buf.addInline(' ');
            }

            buf.add('{');
            buf.addBuffer(bbuf, 1, true);
            buf.addInline('}');
        }

        return buf;
    }

    function nativeName(field: HxbClassField): Null<String> {
        return MetaWriter.nativeName(field.meta);
    }

    public function writeMemberClassVar(field: HxbClassField, read: HxbVarAccess, write: HxbVarAccess, cls: HxbClass): OutputBuffer {
        return new OutputBuffer();
    }

}
