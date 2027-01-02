package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.flags.HxbClassFlag;
import hxb.Typed.HxbFieldAccess;
import hxb.Ast.HxbExpr;
import hxb.Ast.HxbExprDef.EObjectDecl;
import hxb.Ast.HxbExprDef.EConst;
import hxb.Ast.HxbExprDef.EArrayDecl;
import hxb.HxbModuleType;
import hx2go.util.ExprHelper;
import hx2go.util.StringConversions;
import hxb.Ast.HxbObjectField;
import hx2go.util.ObjectFieldHelper;
import hxb.Typed.HxbTypedExprDef;
import hxb.Typed.HxbVar;
import hxb.Typed.HxbVarKind;
import hxb.Typed.HxbVarOrigin;
import hxb.Ast.HxbExprDef;
import hxb.HxbClassField;
import hxb.HxbType;

enum ExternKind {
    ExNone;
    ExModule;
    ExTemplate;
}

class FieldAccessExtern extends CompilerPass {

    static function findClassField(cls: HxbClass, name: String): Null<HxbClassField> {
        for (f in cls.statics) {
            if (f.name == name) return f;
        }

        for (f in cls.fields) {
            if (f.name == name) return f;
        }

        return null;
    }

    static function findAnonField(anon: HxbAnon, name: String): Null<HxbClassField> {
        for (f in anon.fields) {
            if (f.name == name) return f;
        }

        return null;
    }

    public static function getExternInfo(context: IContext, expr: HxbTypedExpr): { kind: ExternKind, ?options: HxbExpr, ?left: HxbTypedExpr, ?right: String, ?field: HxbClassField } {
        return switch expr.expr {
            case TField(left, FAnon(cf)):
                var mt = context.resolve(switch left.t {
                    case TType(tp, _): tp;
                    case _: return { kind: ExNone };
                });

                if (mt == null) {
                    return { kind: ExNone };
                }

                return switch mt {
                    case MTypedef(t): {
                        var anon = switch t.type {
                            case TAnon(x): x;
                            case _: return { kind: ExNone };
                        }

                        var name = cf.name;
                        var info = findAnonField(anon, cf.name);

                        for (fm in info.meta) {
                            switch fm.name {
                                case ":native":
                                    name = switch fm.params[0].expr {
                                        case EConst(CString(s, _)): s;
                                        case _: name;
                                    }

                                case _: null;
                            }
                        }

                        for (m in t.meta) {
                            switch m.name {
                                case ":go.Type": return { kind: ExModule, options: m.params[0], left: left, right: name, field: info };
                                case _: null;
                            }
                        }

                        return { kind: ExTemplate, field: info };
                    }

                    case _: { kind: ExNone };
                }

            case TField(left, FStatic(tp, ref) | FInstance(tp, _, ref) | FClosureInstance(tp, _, ref)): {
                var mt = context.resolve(tp);
                if (mt == null) {
                    return { kind: ExNone };
                }

                return switch mt {
                    case MClass(cls): {
                        var name = ref.name;
                        var info = findClassField(cls, ref.name);
                        if (info == null) {
                            return { kind: ExNone };
                        }

                        if ((cls.flags & HxbClassFlag.CExtern) == 0) {
                            return { kind: ExNone, field: info };
                        }

                        for (fm in info.meta) {
                            switch fm.name {
                                case ":native":
                                    name = switch fm.params[0].expr {
                                        case EConst(CString(s, _)): s;
                                        case _: name;
                                    }

                                case _: null;
                            }
                        }

                        for (m in cls.meta) {
                            switch m.name {
                                case ":go.Type": return { kind: ExModule, options: m.params[0], left: left, right: name, field: info };
                                case _: null;
                            }
                        }

                        return { kind: ExTemplate, field: info };
                    }

                    case _: { kind: ExNone };
                }
            }

            case _: { kind: ExNone };
        }
    }

    static function isPointerDerefCast(expr: HxbTypedExpr, inner: HxbTypedExpr): Bool {
        if (inner == null || inner.t == null || expr.t == null) return false;
        return switch [inner.t, expr.t] {
            case [TAbstract({ name: "Pointer", pack: ["go"] }, params), t] if (hx2go.util.TypeHelper.compare(params[0], t)): true;
            case [t, TAbstract({ name: "Value", pack: ["go"] }, params)] if (hx2go.util.TypeHelper.compare(hx2go.util.TypeHelper.goEraseType(params[0]), t) && hx2go.util.TypeHelper.goEraseType(params[0]).match(TInst(_))): true;
            case _: false;
        }
    }

    static function isIdentityCastTarget(e: HxbTypedExpr): Bool {
        if (e == null) return false;
        return switch e.expr {
            case TLocal(_) | TField(_, FInstance(_) | FStatic(_)): true;
            case TMeta(_, inner) | TParenthesis(inner): isIdentityCastTarget(inner);
            case _: false;
        }
    }

    static function isAddressableReceiver(context: hx2go.IContext, e: HxbTypedExpr): Bool {
        if (e == null) return true;
        return switch e.expr {
            case TLocal(_) | TConst(TThis) | TIdent(_) | TField(_, _): true;
            case TMeta(_, inner) | TParenthesis(inner): isAddressableReceiver(context, inner);
            case TCast(inner, _):
                isPointerDerefCast(e, inner)
                || (isIdentityCastTarget(inner) && inner.t != null && e.t != null && context.goType(inner.t) == context.goType(e.t));
            case TCall({ expr: TIdent("__go__") }, params) if (params.length > 0):
                switch params[0].expr {
                    case TConst(TString(s)):
                        var trimmed = StringTools.trim(s);
                        StringTools.startsWith(trimmed, "*") || StringTools.startsWith(trimmed, "(*");
                    case _: false;
                }
            case _: false;
        }
    }

    static function isExternValueStruct(context: hx2go.IContext, t: HxbType): Bool {
        if (t == null) return false;
        return switch context.normalize(hx2go.util.TypeHelper.follow(context, t, false)) {
            case TAbstract({ name: "Pointer", pack: ["go"] }, _): false;
            case TInst(tp, _):
                switch context.resolve(tp) {
                    case MClass(cls): (cls.flags & HxbClassFlag.CExtern) != 0 && (cls.flags & HxbClassFlag.CInterface) == 0;
                    case _: false;
                }
            case _: false;
        }
    }

    public function match(expr: HxbTypedExpr): Bool {
        return true;
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        if (!expr.expr.match(TField(_, _))) {
            return;
        }

        switch getExternInfo(context, expr) {
            case { kind: ExModule, options: { expr: EObjectDecl(options) }, right: fieldName, field: info }: {
                var typeName = "";
                var pascalCase = true;
                var topLevel = false;
                var imports = [];

                for (opt in options) {
                    switch opt.name {
                        case "name":
                            typeName = ObjectFieldHelper.readString(opt);

                        case "pascalCase":
                            pascalCase = ObjectFieldHelper.readBool(opt, pascalCase);

                        case "topLevel":
                            topLevel = ObjectFieldHelper.readBool(opt, topLevel);

                        case "imports":
                            imports = ObjectFieldHelper.readStringList(opt);

                        case _: null;
                    }
                }

                if (pascalCase) {
                    fieldName = StringConversions.toPascalCase(fieldName);
                }

                expr.expr = switch expr.expr {
                    case TField(_, FStatic(_)): {
                        for (imp in imports) {
                            context.defineImport(frame, imp);
                        }

                        ExprHelper.createUntyped((topLevel ? '' : '$typeName.') + fieldName, []).expr;
                    }

                    case TField(e, FInstance(_) | FClosureInstance(_) | FAnon(_)): {
                        var recv = e;
                        if (!topLevel && info != null && info.kind.match(KMethod(_)) && isExternValueStruct(context, e.t) && !isAddressableReceiver(context, e)) {
                            var tmp = new HxbVar(-1, '_hx_recv_${context.nextTempId()}', VUser(TVOLocalVariable), 0, [], e.pos, e.t);
                            recv = new HxbTypedExpr(TBlock([
                                new HxbTypedExpr(TVar(tmp, e), TVoid, e.pos),
                                new HxbTypedExpr(TLocal(tmp), e.t, e.pos)
                            ]), e.t, e.pos);
                        }
                        ExprHelper.createUntyped((topLevel ? '' : '{0}.') + fieldName, [recv]).expr;
                    }
                    case _: expr.expr;
                }
            }

            case _: null;
        }
    }

}