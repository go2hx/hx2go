package hx2go.writers;

import sys.io.File;
using StringTools;

import hxb.Typed.HxbTypedExpr;
import hx2go.util.OutputBuffer;
import hxb.Typed.HxbTFunc;
import hxb.Typed.HxbTConstant;
import hxb.Typed.HxbFieldAccess;
import hx2go.util.StringConversions;
import hxb.Typed.HxbVar;
import hxb.Typed.HxbModuleTypeRef;
import hxb.Typed.HxbTypedExpr;
import hxb.Typed.HxbTypedExprDef.TConst;
import hxb.Ast.HxbBinop;
import hx2go.util.TypeHelper;
import hx2go.util.ExprHelper;
import hxb.FieldRef;
import hxb.Ast.HxbUnop;
import hxb.Typed.HxbTypedExprDef;
import hxb.Typed.HxbTObjectField;
import hxb.HxbType;
import hxb.HxbModuleType;
import hxb.flags.HxbClassFlag;
import hxb.TypePath;
import hxb.tools.TypedExprTools;
import hxb.EnumFieldRef;
import hxb.Typed.HxbTCase;
import hx2go.normaliser.Semantics;

class ExprWriter extends WriterImpl {

    var absolutePathCache: Map<String, String> = new Map();
    var lineIndexCache = new Map<String, Null<Array<Int>>>();

    function lineIndexFor(file: String): Null<Array<Int>> {
        if (lineIndexCache.exists(file)) {
            return lineIndexCache.get(file);
        }
        var offsets: Null<Array<Int>> = null;
        if (sys.FileSystem.exists(file)) {
            var bytes = File.getBytes(file);
            offsets = [];
            for (i in 0...bytes.length) {
                if (bytes.get(i) == "\n".code) offsets.push(i);
            }
        }
        lineIndexCache.set(file, offsets);
        return offsets;
    }

    public function writeExpr(expr: HxbTypedExpr, topLevel: Bool = false): OutputBuffer {
        if (expr == null) {
            return new OutputBuffer();
        }

        return switch expr.expr {
            case TFunction(func): writeFunction(expr, func, topLevel);
            case TBlock(exprs): writeBlock(expr, exprs, topLevel);
            case TCall({ expr: TField(_, FEnum(tp, ref)) }, params): writeEnumConstructor(tp, ref.name, params);
            case TField(_, FEnum(tp, ref)): writeEnumConstructorRef(expr, tp, ref.name);
            case TCall(e, args): writeCall(expr, e, args);
            case TConst(c): writeConst(expr, c);
            case TField(e, fa): writeField(expr, e, fa);
            case TLocal(v): writeLocalAccess(expr, v);
            case TTypeExpr(ref): writeTypeAccess(expr, ref);
            case TMeta(m, e): writeExpr(e);
            case TIdent(v): writeIdent(expr, v);
            case TCast(e, ref): writeCast(expr, e, ref);
            case TVar(v, e): writeVarDecl(expr, v, e);
            case TUnop(op, postFix, e): writeUnop(expr, op, postFix, e);
            case TParenthesis(e): writeParenthesis(expr, e);
            case TWhile(econd, ebody, normal): writeWhile(expr, econd, ebody, normal);
            case TIf(econd, eif, eelse): writeIfStmt(expr, econd, eif, eelse);
            case TTry(e, catches): writeTry(e, catches);
            case TBinop(op, left, right): writeBinop(expr, op, left, right);
            case TReturn(e): writeReturn(e);
            case TObjectDecl(fields): writeObjectDecl(expr, fields);
            case TArrayDecl(elements): writeArrayDecl(expr.t, elements);
            case TArray(e, idx): writeArrayAccess(expr, e, idx);
            case TNew(tp, params, el): writeNew(expr, tp, params, el);
            case TEnumIndex(e): writeEnumIndex(expr, e);
            case TEnumParameter(e, ef, index): writeEnumParameter(expr, e, ef, index);
            case TSwitch(subject, cases, edef): writeSwitch(expr, subject, cases, edef);
            case TBreak: new OutputBuffer("break");
            case TContinue: new OutputBuffer("continue");
            case _: new OutputBuffer();
        }
    }

    public function toLocation(p):haxe.display.Position.Location {

        var infos = haxe.macro.PositionTools.getInfos(p);
        var offsets = lineIndexFor(infos.file);
        if (offsets == null) {
            return null;
        }

        var min = infos.min;
        var lo = 0;
        var hi = offsets.length; // first index with offset >= min
        while (lo < hi) {
            var mid = (lo + hi) >> 1;
            if (offsets[mid] < min) lo = mid + 1;
            else hi = mid;
        }
        var line = lo + 1;
        var lineStart = lo > 0 ? offsets[lo - 1] + 1 : 0;
        var start = { line: line, character: min - lineStart };

        return {
            file: null,
            range: { start: start, end: null }
        };
    }

    public function writeSwitch(expr: HxbTypedExpr, subject: HxbTypedExpr, cases: Array<HxbTCase>, edef: Null<HxbTypedExpr>): OutputBuffer {
        var buf = new OutputBuffer();

        buf.addInline('switch ');
        buf.addBufferInline(writeExpr(subject));
        buf.addInline(' {');

        for (c in cases) {
            buf.add('');
            buf.add('case ', 1, false);
            buf.addInline(c.patterns.map(p -> writeExpr(p).toString()).join(', '));
            buf.add(':');
            buf.addBuffer(writeExpr(c.expr), 2);
        }

        if (edef != null) {
            buf.add('');
            buf.add('default: ', 1);
            buf.addBuffer(writeExpr(edef), 2, false);
        }

        buf.add('');
        buf.addInline('}');

        return buf;
    }

    public function writeEnumParameter(expr: HxbTypedExpr, e: HxbTypedExpr, ef: EnumFieldRef, index: Int): OutputBuffer {
        var buf = new OutputBuffer();

        // guard a null panic
        var returnType = writer.types.writeHxbType(expr.t).toString();
        buf.addInline('func() $returnType { _hx_d := (');


        if (e.t != null && e.t.match(TDynamic(_) | TDynamicAny)) {
            buf.addInline('Hx_Field_go_haxe_hxdynamic_ensureInterface(');
            buf.addBufferInline(writeExpr(e));
            buf.addInline(').(Hx_Obj_VTable_go_haxe__hxenumvalue__hxenumvalue)');
        } else {
            buf.addBufferInline(writeExpr(e));
        }

        buf.addInline('.Hx_Field_enumParameter($index)); if _hx_d == nil { var _hx_z $returnType; return _hx_z }; ');
        buf.addInline('return _hx_d.($returnType) }()');

        return buf;
    }

    public function writeEnumIndex(expr: HxbTypedExpr, e: HxbTypedExpr): OutputBuffer {
        var buf = new OutputBuffer();

        if (e.t != null && e.t.match(TDynamic(_) | TDynamicAny)) {
            // Dynamic may hold a reflect.Value
            // unwrap it to the concrete enum before asserting the enumIndex interface
            buf.addInline('Hx_Field_go_haxe_hxdynamic_ensureInterface(');
            buf.addBufferInline(writeExpr(e));
            buf.addInline(').(Hx_Obj_VTable_go_haxe__hxenumvalue__hxenumvalue).Hx_Field_enumIndex()');
            return buf;
        }

        if (e.expr.match(TConst(TNull))) {
            buf.addInline('((');
            buf.addBufferInline(writer.types.writeHxbType(e.t));
            buf.addInline(')(nil)).Hx_Field_enumIndex()');
            return buf;
        }

        buf.addBufferInline(writeExpr(e));
        buf.addInline('.Hx_Field_enumIndex()');

        return buf;
    }

    public function writeEnumConstructorRef(expr:HxbTypedExpr, tp: TypePath, name: String): OutputBuffer {
        var mt = writer.context.resolve(tp);
        var path = StringConversions.moduleTypeGetTypePath(mt);
        var ctorName = '${StringConversions.typePathEnumName(path)}_${name}';

        switch expr.t {
            case TFun(args, ret):
                var params = [for (i in 0...args.length) '_hx_a$i ${writer.types.writeHxbType(args[i].t)}'];
                var fields = [for (i in 0...args.length) '_hx_a$i'];
                var retTypeString = writer.types.writeHxbType(ret).toString();
                return new OutputBuffer('func (${params.join(", ")}) $retTypeString { return $ctorName{${fields.join(", ")}}}');
            default:
                return new OutputBuffer('$ctorName{}');
        }
    }

    public function writeEnumConstructor(tp: TypePath, name: String, params: Array<HxbTypedExpr>): OutputBuffer {
        var mt = writer.context.resolve(tp);
        var path = StringConversions.moduleTypeGetTypePath(mt);
        var ctorName = '${StringConversions.typePathEnumName(path)}_${name}';

        return new OutputBuffer(
            params.length > 0 ?
            '$ctorName{ ${params.map(p -> writeExpr(p).toString()).join(", ") } }' :
            '$ctorName{}'
        );
    }

    public function writeNew(expr: HxbTypedExpr, tp: TypePath, params: Array<HxbType>, el: Array<HxbTypedExpr>): OutputBuffer {
        var buf = new OutputBuffer();

        buf.addInline('${writer.context.resolvedInstanceName(tp)}_CreateInstance(');

        for (argIdx in 0...el.length) {
            var arg = el[argIdx];
            buf.addBufferInline(writeValueExpr(arg));

            if (argIdx != el.length - 1) {
                buf.addInline(", ");
            }
        }

        buf.addInline(')');

        return buf;
    }

    function writeValueExpr(expr:HxbTypedExpr):OutputBuffer {
        return switch expr.expr {
            case TBlock(exprs) if (exprs.length > 0 && expr.t != null && !expr.t.match(TVoid)):
                writeBlockValue(expr, exprs);
            case TVar(v, init) if (init != null && v.type != null):
                writeVarValue(v, init);
            default:
                writeExpr(expr);
        }
    }

    function writeBlockValue(expr:HxbTypedExpr, exprs:Array<HxbTypedExpr>):OutputBuffer {
        var buf = new OutputBuffer();
        buf.addInline('func() ');
        buf.addBufferInline(writer.types.writeHxbType(expr.t));
        buf.add(' {');
        for (i in 0...exprs.length - 1) {
            buf.addBuffer(writeExpr(exprs[i]), 1);
        }
        buf.addBuffer(writeReturn(exprs[exprs.length - 1]), 1);
        buf.addInline('}()');
        return buf;
    }

    function writeVarValue(v:HxbVar, init:HxbTypedExpr):OutputBuffer {
        var buf = new OutputBuffer();
        var varType = writer.types.writeHxbType(v.type);
        buf.addInline('func () ');
        buf.addBufferInline(varType);
        buf.add(' {');
        buf.add('var ${v.name} = ', 1);
        buf.addBuffer(writeExpr(init), 1);
        buf.add('return ${v.name}', 1);
        buf.addInline('}()');
        return buf;

    }

    public function writeArrayDecl(t:HxbType, elements: Array<HxbTypedExpr>): OutputBuffer {
        var buf = new OutputBuffer();
        var elem = switch TypeHelper.followToDef(writer.context, t) {
            case TInst(_, params) | TAbstract(_, params): params[0];
            case TDynamic(_) | TDynamicAny: t;
            case _: throw "type is not array type for arrayDecl?";
        };

        buf.addInline("HxMakeArray[");
        buf.addBufferInline(writer.types.writeHxbType(elem));

        if (elements.length == 0) buf.addInline(']()');
        else {
            buf.addInline(']( ');

            for (idx in 0...elements.length) {
                buf.addBufferInline(writeExpr(elements[idx]));
                if (idx < elements.length - 1) {
                    buf.addInline(', ');
                }
            }

            buf.addInline(' )');
        }

        if (elem.match(TDynamic(_) | TDynamicAny | TTypeParam(_))) {
            buf.addInline('.Dyn()');
        }

        return buf;
    }

    public function writeArrayAccess(expr: HxbTypedExpr, e: HxbTypedExpr, eidx: HxbTypedExpr): OutputBuffer {
        var buf = new OutputBuffer();

        buf.addBufferInline(writeExpr(e));
        buf.addInline('.Get(');
        buf.addBufferInline(writeExpr(eidx));
        buf.addInline(')');

        return buf;
    }

    function scalarElementConversion(expr: HxbTypedExpr, e: HxbTypedExpr): Null<String> {
        var want = switch expr.t {
            case TInt: "int32";
            case TFloat: "float64";
            case _: return null;
        }

        var elem = concreteArrayElement(e.t);
        if (elem == null) {
            return null;
        }

        return want == writer.types.writeHxbType(elem).toString() ? null : want;
    }

    function fromAny(target: HxbType, anyExpr: String): String {
        var toType = writer.types.writeHxbType(target).toString();
        var inner = Semantics.getNullableType(writer.context, target);
        var value = inner == null
            ? castFromAny(target, toType, '_hx_d')
            : '$toType{ Value: ${castFromAny(inner, writer.types.writeHxbType(inner).toString(), '_hx_d')}, Valid: true }';

        return 'func() $toType { _hx_d := $anyExpr; if _hx_d == nil { var _hx_z $toType; return _hx_z }; return $value }()';
    }

    function castFromAny(t: HxbType, goType: String, valueVar: String): String {
        var ifaceName = interfaceInstanceName(t);
        if (ifaceName != null) {
            return 'Hx_Field_go_haxe_hxdynamic_toClass($valueVar, "$ifaceName").($goType)';
        }

        return 'HxCastAny[$goType]($valueVar)';
    }

    function interfaceInstanceName(t: HxbType): Null<String> {
        return switch TypeHelper.follow(writer.context, t) {
            case TInst(tp, _):
                switch writer.context.resolve(tp) {
                    case MClass(cls) if (cls.flags & HxbClassFlag.CInterface != 0):
                        StringConversions.typePathClassInstanceName(cls.path);
                    case _: null;
                }
            case _: null;
        }
    }

    function concreteArrayElement(t: HxbType): Null<HxbType> {
        if (t == null) {
            return null;
        }

        return switch TypeHelper.followToDef(writer.context, t) {
            case TInst({ name: 'Array', pack: [] }, [el]):
                (el == null || el.match(TDynamic(_) | TDynamicAny)) ? null : el;
            case _: null;
        }
    }

    function goArrayElem(t: HxbType): Null<String> {
        if (t == null) {
            return null;
        }
        var go = writer.types.writeHxbType(t).toString();
        if (StringTools.startsWith(go, "HxArray[") && StringTools.endsWith(go, "]")) {
            return go.substring("HxArray[".length, go.length - 1);
        }
        return null;
    }

    function isDynamicArrayType(t: HxbType): Bool {
        if (t == null) {
            return false;
        }

        return switch TypeHelper.followToDef(writer.context, t) {
            case TInst({ name: 'Array', pack: [] }, [el]):
                el == null || el.match(TDynamic(_) | TDynamicAny);
            case _: false;
        }
    }

    public function writeObjectDecl(expr: HxbTypedExpr, fields: Array<HxbTObjectField>): OutputBuffer {
        var buf = new OutputBuffer();
        buf.addInline('any(map[string]any{ ');

        for (i in 0...fields.length) {
            var field = fields[i];

            buf.addInline('${StringConversions.quoteString(field.name)}: ');
            buf.addBufferInline(writeExpr(field.expr));

            if (i < fields.length - 1) {
                buf.addInline(', ');
            }
        }

        buf.addInline(' })');

        return buf;
    }

    public function writeFunction(expr: HxbTypedExpr, func: HxbTFunc, topLevel: Bool): OutputBuffer {
        if (topLevel) {
            return writeExpr(func.expr, topLevel);
        } else {
            var buf = new OutputBuffer();

            var field = new hxb.HxbClassField("temp", null, null);
            field.expr = new hxb.HxbClassField.HxbFieldExpr(expr,null);
            var funcArgInfo = new ClassWriter(writer).writeFunctionArgs(expr.t, field);

            switch expr.t {
                 case TFun(_, ret):
                    var paramStrs = [];
                    for (i in 0...funcArgInfo.args.length) {
                        var arg = funcArgInfo.args[i];
                        paramStrs.push('${arg.name} ${writer.types.writeHxbType(arg.t).toString()}');
                    }

                    buf.addInline('func(${paramStrs.join(", ")}) ${ret == TVoid ? "" : writer.types.writeHxbType(ret).toString()}');

                 case _: null;
             }

            buf.addBufferInline(funcArgInfo.wrapperStart);
            buf.addBufferInline(writeExpr(func.expr));
            buf.addBufferInline(funcArgInfo.wrapperEnd);

            return buf;
        }
    }

    public function writeReturn(expr: Null<HxbTypedExpr>): OutputBuffer {
        var buf = new OutputBuffer("return");

        if (expr != null) {
            buf.addInline(' ');
            buf.addBufferInline(writeExpr(expr));
        }

        return buf;
    }

    public function writeBlock(expr: HxbTypedExpr, exprs: Array<HxbTypedExpr>, topLevel:Bool=false): OutputBuffer {
        var buf = new OutputBuffer();
        buf.add("{");
        var lastMap = '';
        for (i in 0...exprs.length) {
            var e = exprs[i];
            if (buf.endedWithBlock()) {
                buf.add(''); // makes code more readable when you deal with nesting
            }

            if (writer.context.sourcelineComments && topLevel) {
                buf.addInline(addJumpComment(e));
            }

            var stmt = writeExpr(e);
            if (writer.context.sourcemaps) {
                var map = sourcemap(e);
                if (map == '') map = nextSourcemap(exprs, i + 1);
                if (map == '') map = lastMap;
                lastMap = map;

                buf.add(stampLines(stmt.toString(), map), 1);
            } else {
                buf.addBuffer(stmt, 1);
            }
        }

        buf.addInline("}");

        return buf;
    }

    function addJumpComment(e:HxbTypedExpr) {
        #if go
        if (e.pos != null) {
            var lineNumber = toLocation(e.pos)?.range.start.line;
            if (lineNumber == null)
                return '';
            var path = haxe.io.Path.normalize(e.pos.file);
            path = go.path.Filepath.abs(path).sure();
            if (Sys.systemName() == "Windows") {
                path = "/" + path;
            }
            return '// file://' + path + "#" + lineNumber + "\n";
        }
        #end
        return '';
    }

    function stampLines(text:String, sourcemap:String):String {
        var lines = text.split("\n");
        var out = new StringBuf();
        for (i in 0...lines.length) {
            if (i > 0) out.add("\n");
            var line = lines[i];
            if (StringTools.ltrim(line).substr(0, 6) == "/*line") {
                out.add(line);
            } else {
                out.add(sourcemap + line);
            }
        }
        return out.toString();
    }

    function sourcemap(e: HxbTypedExpr): String {
        if (e.pos != null) {
            var lineNumber = toLocation(e.pos)?.range.start.line;
            if (lineNumber == null)
                return '';
            return '/*line ' + absoluteSourcePath(e.pos.file) + ':' + lineNumber + '*/ ';
        }
        return '';
    }

    function absoluteSourcePath(file: String): String {
        var cached = absolutePathCache.get(file);
        if (cached != null) return cached;

        var path = haxe.io.Path.normalize(sys.FileSystem.absolutePath(haxe.io.Path.normalize(file)));

        absolutePathCache.set(file, path);
        return path;
    }

    function nextSourcemap(exprs: Array<HxbTypedExpr>, from: Int): String {
        for (i in from...exprs.length) {
            var map = sourcemap(exprs[i]);
            if (map != '') return map;
        }

        return '';
    }

    public function writeCast(expr: HxbTypedExpr, e: HxbTypedExpr, ref: HxbModuleTypeRef): OutputBuffer {
        var buf = new OutputBuffer();

        if (e.t == null) {
            return writeExpr(e);
        }

        switch [e.t, expr.t] {
            case [_, TVoid]:
                buf.addBufferInline(writeExpr(e));

            case [TInst({ name: "Array", pack: [] }, [fp]) | TAbstract({ name: "Vector", pack: ["haxe", "ds"] }, [fp]), TInst({ name: "Array", pack: []}, [tp]) | TAbstract({ name: "Vector", pack: ["haxe", "ds"] }, [tp])]:
                var want = writer.types.writeHxbType(tp).toString();
                var have = writer.types.writeHxbType(fp).toString();

                if (want == have) {
                    buf.addBufferInline(writeExpr(e));
                } else {
                    buf.addInline('HxMakeArrayView[${want}]( ');
                    buf.addBufferInline(writeExpr(e));
                    buf.addInline(' )');
                }

            case [(TDynamic(_) | TDynamicAny), (TDynamic(_) | TDynamicAny)]:
                buf.addBufferInline(writeExpr(e));

            case [(TDynamic(_) | TDynamicAny), _] if (concreteArrayElement(expr.t) != null):
                buf.addInline('HxAnyToTypedArray[${writer.types.writeHxbType(concreteArrayElement(expr.t))}](');
                buf.addBufferInline(writeExpr(e));
                buf.addInline(')');

            case [(TDynamic(_) | TDynamicAny), _] if (isDynamicArrayType(expr.t)):
                buf.addInline('HxAnyToArray(');
                buf.addBufferInline(writeExpr(e));
                buf.addInline(')');

            case [(TDynamic(_) | TDynamicAny), _]:
                var box = expr.pos?.file.endsWith("HxDynamic.hx") ? 'any' : 'Hx_Field_go_haxe_hxdynamic_ensureInterface'; // this is a really bad hack, I know...
                buf.addInline(fromAny(expr.t, '$box(${writeExpr(e)})'));

            case [TString, TInt]:
                buf.addBufferInline(writeExpr(e)); // TODO: investigate this better

            case [(TInt | TFloat), (TDynamic(_) | TDynamicAny)] if (ExprHelper.isNumericConst(e)):
                var scalarGo = writer.types.writeHxbType(e.t).toString();
                buf.addInline('(($scalarGo)(');
                buf.addBufferInline(writeExpr(e));
                buf.addInline('))');

            case _ if (goArrayElem(e.t) != null && goArrayElem(expr.t) != null):
                var want = goArrayElem(expr.t);
                var have = goArrayElem(e.t);
                if (want == have) {
                    buf.addBufferInline(writeExpr(e));
                } else {
                    buf.addInline('HxMakeArrayView[${want}]( ');
                    buf.addBufferInline(writeExpr(e));
                    buf.addInline(' )');
                }

            case _:
                var targetElem = goArrayElem(expr.t);
                if (targetElem != null && goArrayElem(e.t) == null) {
                    if (targetElem == "any") {
                        buf.addInline('HxAnyToArray(');
                        buf.addBufferInline(writeExpr(e));
                        buf.addInline(')');
                    } else {
                        buf.addInline('HxAnyToTypedArray[${targetElem}](');
                        buf.addBufferInline(writeExpr(e));
                        buf.addInline(')');
                    }
                } else if (isIdentityLocalCast(expr, e)) {
                    buf.addBufferInline(writeExpr(e));
                } else if (e.expr.match(TConst(TNull))) {
                    // @:fromNull = allows implicit use of null
                    // "static targets will convert it to the default value"
                    buf.addInline('HxDefault[');
                    buf.addBufferInline(writer.types.writeHxbType(expr.t));
                    buf.addInline(']()');
                } else if (writer.types.writeHxbType(e.t).toString() == "any"
                    && writer.types.writeHxbType(expr.t).toString() != "any"
                    && !isRawGoCodeInjection(e)) {
                    // needs type assertion: any.(T)
                    buf.addInline(fromAny(expr.t, writeExpr(e).toString()));
                } else {
                    buf.addInline('(');
                    buf.addInline('(');
                    buf.addBufferInline(writer.types.writeHxbType(expr.t));
                    buf.addInline(')');
                    buf.addInline('(');
                    buf.addBufferInline(writeExpr(e));
                    buf.addInline(')');
                    buf.addInline(')');
                }

        }

        return buf;
    }

    function storedVarField(tp: TypePath, name: String): Null<hxb.HxbClassField> {
        return switch writer.context.resolve(tp) {
            case MClass(cls) if ((cls.flags & HxbClassFlag.CExtern) == 0):
                var cf = cls.fields.concat(cls.statics).filter(f -> f.name == name || StringConversions.nameToFieldName(f.name) == name)[0];
                if (cf == null || cf.type == null) null
                else switch cf.kind {
                    case KVar(AccNormal | AccNo | AccCtor, _): cf;
                    case _: null;
                }

            case _: null;
        }
    }

    function isIdentityLocalCast(expr: HxbTypedExpr, e: HxbTypedExpr): Bool { // if type is same
        return switch e.expr {
            case TLocal(v) if (v.type != null && expr.t != null):
                writer.types.writeHxbType(v.type).toString() == writer.types.writeHxbType(expr.t).toString(); // done like this since we need go type equality, not haxe

            case TField(_, FInstance(tp, _, ref) | FStatic(tp, ref)) if (expr.t != null):
                var cf = storedVarField(tp, ref.name);
                cf != null && writer.types.writeHxbType(cf.type).toString() == writer.types.writeHxbType(expr.t).toString();

            case TMeta(_, inner) | TParenthesis(inner):
                isIdentityLocalCast(expr, inner);

            case _: false;
        }
    }

    function isRawGoCodeInjection(e: HxbTypedExpr): Bool {
        return switch e.expr {
            case TCall({ expr: TIdent("__go__") }, _): true;
            case TMeta(_, inner) | TParenthesis(inner): isRawGoCodeInjection(inner);
            case _: false;
        }
    }

    public function writeTry(e: HxbTypedExpr, catches:Array<hxb.Typed.HxbTCatch>):OutputBuffer {
        var buf = new OutputBuffer();
        buf.add('func() {');

        buf.add('defer func() {', 1);
        buf.add('if _hx_ex := Hx_Field_haxe__exception_exception_fields__checkException(recover()); _hx_ex != nil {', 2, true);

        if (catches.length > 0 && (catches[0].v.type == null || writer.types.writeHxbType(catches[0].v.type).toString() == "any")) {
            var catchName = hx2go.util.ReservedNames.sanitise(catches[0].v.name);
            buf.add('$catchName := Hx_Field_haxe_exception_catchValue(_hx_ex, "any")');
            buf.add('_ = $catchName');
            buf.addBuffer(writeExpr(catches[0].expr), 2);
            buf.add('}', 1, true);
            buf.add('}()', 1, false);
            buf.add('');
            buf.addBuffer(writeExpr(e), 1);
            buf.addInline('}()');
            return buf;
        }

        for (i in 0...catches.length) {
            var c = catches[i];
            var catchName = hx2go.util.ReservedNames.sanitise(c.v.name);
            var goType = c.v.type == null ? "any" : writer.types.writeHxbType(c.v.type).toString();
            var prefix = i == 0 ? '' : '} else ';
            var assertion = goType == "any" ? ', true' : '.($goType)';

            buf.add('${prefix}if $catchName, _hx_ok := Hx_Field_haxe_exception_catchValue(_hx_ex, "$goType")$assertion; _hx_ok {', 2, true);
            buf.add('_ = $catchName');
            buf.addBuffer(writeExpr(c.expr), 2);
        }

        buf.add('} else { panic(_hx_ex) }', 1, true); // not ours, let an outer catch have it
        buf.add('}', 1, true);
        buf.add('}()', 1, false);
        buf.add('');
        
        buf.addBuffer(writeExpr(e), 1);
        buf.addInline('}()');

        return buf;
    }

    public function writeIfStmt(expr: HxbTypedExpr, econd: HxbTypedExpr, eif: HxbTypedExpr, eelse: Null<HxbTypedExpr>): OutputBuffer {
        var buf = new OutputBuffer();

        buf.addInline('if ');
        buf.addBufferInline(writeExpr(econd));
        buf.addInline(' ');
        buf.addBufferInline(writeExpr(eif));

        if (eelse != null) {
            buf.addInline(' else ');
            buf.addBufferInline(writeExpr(eelse));
        }

        return buf;
    }

    public function writeWhile(expr: HxbTypedExpr, econd: HxbTypedExpr, ebody: HxbTypedExpr, normalWhile: Bool): OutputBuffer {
        var buf = new OutputBuffer(); // TODO: handle normalWhile (do {} while(...) vs while (...) {})

        buf.addInline('for ');
        if (!econd.expr.match(TParenthesis({expr: TConst(TBool(true))}))) {
            buf.addBufferInline(writeExpr(econd));
        }
        buf.addInline(' ');
        buf.addBufferInline(writeExpr(ebody));

        return buf;
    }

    public function writeParenthesis(expr: HxbTypedExpr, e: HxbTypedExpr): OutputBuffer {
        var buf = new OutputBuffer();

        buf.addInline('(');
        buf.addBufferInline(writeExpr(e));
        buf.addInline(')');

        return buf;
    }

    public function writeCall(expr: HxbTypedExpr, ecall: HxbTypedExpr, args: Array<HxbTypedExpr>): OutputBuffer {
        var buf = new OutputBuffer();
        var estr = writeExpr(ecall);

        if (estr.toString() == "__resources__") {
            var cpy = args.copy();
            // {name:String, data:String, str:String}
            buf.add('HxMakeArray[any](\n');
            for (name => value in writer.context.res) {
                var valueString = haxe.crypto.Base64.encode(value).toString();
                buf.add('any(map[string]any{"name": any(`$name`), "data": any(`$valueString`), "str": any(HxStringNull)}),\n');
            }
            buf.add("),");
            return buf;
        }

        if (estr.toString() == "__go__") { // untyped __go__();
            var cpy = args.copy();
            return writeRaw(cpy.shift(), cpy);
        }

        buf.addBufferInline(estr);
        buf.addInline("(");

        for (argIdx in 0...args.length) {
            var arg = args[argIdx];
            buf.addBufferInline(writeValueExpr(arg));

            if (argIdx != args.length - 1) {
                buf.addInline(", ");
            }
        }

        buf.addInline(")");

        return buf;
    }

    static function refersTo(e: HxbTypedExpr, name: String): Bool {
        return switch e.expr {
            case TLocal(v) if (v.name == name): true;
            case _:
                var found = false;
                hxb.tools.TypedExprTools.iter(e, c -> found = found || (c != null && refersTo(c, name)));
                found;
        }
    }

    public function writeVarDecl(expr: HxbTypedExpr, v: HxbVar, vexpr: HxbTypedExpr): OutputBuffer {
        var buf = new OutputBuffer();

        var isNullInit = vexpr != null
            && vexpr.expr.match(TConst(TNull) | TCast({ expr: TConst(TNull) }, _));
        var isStringType = v.type != null && switch TypeHelper.follow(writer.context, v.type, false) {
            case TString
               | TInst({ name: "String", pack: [] }, _)
               | TAbstract({ name: "String", pack: [] }, _): true;
            case _: false;
        }

        var hasInit = vexpr != null && (!isNullInit || isStringType);

        buf.addInline('var ${v.name} ');
        buf.addBufferInline(writer.types.writeHxbType(v.type));

        if (hasInit && v.name != "_" && !refersTo(vexpr, v.name)) {
            var init = isNullInit && isStringType ? new OutputBuffer("HxStringNull") : writeExpr(vexpr);
            buf.addInline(' = ');
            buf.addBufferInline(init);
            buf.addInline('\n_ = ${v.name}');
            return buf;
        }

        if (v.name != "_") {
            buf.addInline('; _ = ${v.name}');
        }

        if (hasInit) {
            buf.addInline('\n${v.name} = ');
            if (isNullInit && isStringType) {
                buf.addInline("HxStringNull");
            } else {
                buf.addBufferInline(writeExpr(vexpr));
            }
        }

        return buf;
    }


    public function writeBinop(expr: HxbTypedExpr, op: HxbBinop, left: HxbTypedExpr, right: HxbTypedExpr): OutputBuffer {
        var buf = new OutputBuffer();
        var opStr = switch (op) {
            case OpAdd: "+";
            case OpSub: "-";
            case OpMult: "*";
            case OpDiv: "/";
            case OpAssign: "=";
            case OpEq: "==";
            case OpNotEq: "!=";
            case OpGt: ">";
            case OpGte: ">=";
            case OpLt: "<";
            case OpLte: "<=";
            case OpAnd: "&";
            case OpOr: "|";
            case OpXor: "^";
            case OpBoolAnd: "&&";
            case OpBoolOr: "||";
            case OpShl: "<<";
            case OpShr: ">>";
            case OpUShr: ""; // throw "OpUShr not supported"; // TODO: preprocess as this isn't valid
            case OpMod: "%";
            case OpInterval: throw "OpInterval not supported";  // TODO: preprocess as this isn't valid
            case OpArrow: throw "OpArrow not supported"; // TODO: preprocess as this isn't valid
            case OpIn: throw "OpIn not supported"; // TODO: preprocess as this isn't valid
            case OpNullCoal: throw "OpNullCoal not supported"; // TODO: preprocess as this isn't valid

            case OpAssignOp(inner):
                switch (inner) {
                    case OpAdd: "+=";
                    case OpSub: "-=";
                    case OpMult: "*=";
                    case OpDiv: "/=";
                    case OpAnd: "&=";
                    case OpOr: "|=";
                    case OpXor: "^=";
                    case OpShl: "<<=";
                    case OpShr: ">>=";
                    case OpUShr: ""; // throw "OpUShr not supported";  // TODO: preprocess as this isn't valid
                    case OpMod: "%=";
                    default:
                        throw 'Unsupported assignment operator: $inner';
                }
        };

        if (op != OpAssign) {
            buf.addInline('(');
        }

        switch left.expr {
            case TArray(e, idx) if (op == OpAssign):
                buf.addBufferInline(writeExpr(e));
                buf.addInline('.Set(');
                buf.addBufferInline(writeExpr(idx));
                buf.addInline(', ');
                buf.addBufferInline(writeExpr(right));
                buf.addInline(')');

            case _:
                buf.addBufferInline(writeExpr(left));
                buf.addInline(' $opStr ');
                buf.addBufferInline(writeExpr(right));
        }

        if (op != OpAssign) {
            buf.addInline(')');
        }

        return buf;
    }

    public function writeUnop(expr: HxbTypedExpr, op: HxbUnop, postFix: Bool, e: HxbTypedExpr): OutputBuffer {
        var buf = new OutputBuffer();
        var opStr = switch op {
            case OpIncrement: "++";
            case OpDecrement: "--";
            case OpNot: "!";
            case OpNeg: "-";
            case OpNegBits: "^";
            case OpSpread: "";
        }

        if (!postFix) {
            buf.addInline(opStr);
        }

        buf.addBufferInline(writeExpr(e));

        if (postFix) {
            buf.addInline(opStr);
        }

        return buf;
    }

    public function writeConst(expr: HxbTypedExpr, c: HxbTConstant): OutputBuffer {
        var str = switch c {
            case TNull: switch TypeHelper.follow(writer.context, expr.t, false) {
                case TString
                   | TInst({ name: "String", pack: [] }, _)
                   | TAbstract({ name: "String", pack: [] }, _):
                        var goType = writer.types.writeHxbType(expr.t).toString();
                        goType == "string" ? "HxStringNull" : '(($goType)(HxStringNull))';
                case t if (t.match(TFun(_))):
                        '((${writer.types.writeHxbType(t)})(nil))';
                case _: "nil";
            }
            case TThis: "this";
            case TSuper: "this";
            case TBool(v): Std.string(v);
            case TInt(v): Std.string(v);
            case TFloat(v): 'float64($v)';
            case TString(v): StringConversions.quoteString(v);
        }

        return new OutputBuffer(str);
    }

    // Use the declaring field's HXB identity and the direct superclass embeddings.
    function inheritedFieldPath(e: HxbTypedExpr, ref: FieldRef): String {
        if (ref.owner == null || ref.name == null) return "";
        var ownerType = writer.context.resolve(ref.owner);
        if (ownerType == null) return "";
        var owner = switch ownerType {
            case MClass(cls): cls;
            case _: return "";
        }
        if (owner.flags & (HxbClassFlag.CExtern | HxbClassFlag.CInterface) != 0) return "";

        var field = Lambda.find(owner.fields, field ->
            (field.name == ref.name || StringConversions.nameToFieldName(field.name) == ref.name)
            && field.kind.match(KVar(_, _)) && writer.classes.shouldGenVar(field));
        if (field == null) return "";

        var receiverType = switch e.expr {
            case TLocal(v): v.type;
            case _: e.t;
        };
        if (receiverType == null) return "";
        var followed = TypeHelper.follow(writer.context, receiverType, false);
        if (followed == null) return "";
        var current = switch followed {
            case TInst(actual, _): actual;
            case _: return "";
        };

        var path = [];
        while (current != null) {
            var moduleType = writer.context.resolve(current);
            if (moduleType == null) return "";
            var cls = switch moduleType {
                case MClass(cls): cls;
                case _: return "";
            }
            if (cls.flags & (HxbClassFlag.CExtern | HxbClassFlag.CInterface) != 0) return "";
            if (cls.path.dotPath() == owner.path.dotPath()) {
                return path.length == 0 ? "" : path.join(".") + ".";
            }
            current = cls.superClass?.t;
            if (current != null) path.push(writer.context.resolvedInstanceName(current));
        }
        return "";
    }

    public function writeField(expr: HxbTypedExpr, e: HxbTypedExpr, fa: HxbFieldAccess): OutputBuffer {
        var estr = writeExpr(e);
        var str = switch fa {
            case FInstance(c, params, cf):
                '${estr}.${inheritedFieldPath(e, cf)}${cf.name}';
            case FStatic(c, cf): {
                var m = writer.context.resolve(c);
                if (m == null) {
                    throw 'Could not resolve module for type path: ${c}';
                }

                var tp = StringConversions.moduleTypeGetTypePath(m);
                StringConversions.typePathStaticFieldName(cf.name, tp);
            }
            case FAnon(cf): '${estr}.${StringConversions.toPascalCase(cf.name)}';
            case FClosureInstance(c, params, cf): '${estr}.${cf.name}';
            case FClosureAnon(cf): '${estr}.${cf.name}';
            case FEnum(e, ef): '${estr}.${ef.name}';
            case FDynamic(s): '${estr}.${s}';
        }

        return new OutputBuffer(str);
    }

    public function writeLocalAccess(expr: HxbTypedExpr, v: HxbVar): OutputBuffer {
        return new OutputBuffer(v.name);
    }

    public function writeTypeAccess(expr: HxbTypedExpr, ref: HxbModuleTypeRef): OutputBuffer {
        var str = switch ref {
            case MTTypedef(tp) | MTUnknown(tp): writer.types.writeModuleType(tp, []);

            case MTAbstract(tp): {
                var m = writer.context.resolve(tp);
                if (m == null ) ""
                else {
                    var ntp = StringConversions.moduleTypeGetTypePath(m);
                    '${StringConversions.typePathAbstractName(ntp)}_RTTI';
                }
            }

            case MTClass(tp): {
                var m = writer.context.resolve(tp);
                if (m == null ) ""
                else {
                    var ntp = StringConversions.moduleTypeGetTypePath(m);
                    /* ntp = switch ntp {
                        case { name: "String", pack: [] }: new TypePath(["go", "haxe"], "HxString", "HxString");
                        case { name: "Array", pack: [] }: new TypePath(["go", "haxe"], "HxArray", "HxArray");
                        case _: ntp;
                    } */
                    switch m {
                        case MClass(cls) if (!writer.classes.externValues.contains(cls)): writer.classes.externValues.push(cls);
                        case _: null;
                    }

                    '${StringConversions.typePathClassInstanceName(ntp)}_RTTI';
                }
            }

            case MTEnum(tp): {
                var m = writer.context.resolve(tp);
                if (m == null ) ""
                else {
                    var ntp = StringConversions.moduleTypeGetTypePath(m);
                    '${StringConversions.typePathEnumName(ntp)}_RTTI';
                }
            }
        }

        return new OutputBuffer(str);
    }

    public function writeRaw(template: HxbTypedExpr, args: Array<HxbTypedExpr>): OutputBuffer {
        var tmpstr = switch template?.expr {
            case TConst(TString(x)): x;
            case _: "";
        }

        // switch to NUL character
        // replaced code doesn't collide with {index} replacement
        for (idx in 0...args.length) {
            tmpstr = tmpstr.replace('{$idx}', '\x00$idx\x00');
        }

        for (idx in 0...args.length) {
            tmpstr = tmpstr.replace('\x00$idx\x00', writeExpr(args[idx]).toString());
        }

        return new OutputBuffer(tmpstr);
    }

    public function writeIdent(expr: HxbTypedExpr, ident: String): OutputBuffer {
        return new OutputBuffer(ident);
    }

}
