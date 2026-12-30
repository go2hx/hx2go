package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.Typed.HxbTypedExprDef;
import hxb.HxbType;
import hx2go.util.TypeHelper;
import hx2go.util.ExprHelper;
import hx2go.passes.FieldAccessExtern.ExternKind;

class TypeNormaliserCallReturn extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TCall({ expr: TIdent("__go__") }, _): false; // untyped __go__(), there is no signature
            case TCall(_): true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TCall({ t: ct, expr: f }, _):
                switch TypeHelper.follow(context, ct) {
                    case TFun(params, ret): normCall(expr, f, params, ret);
                    case _:
                }

            default:
        }
    }

    function normCall(expr: HxbTypedExpr, f: HxbTypedExprDef, params: Array<HxbFunArg>, ret: HxbType): Void {
        var ext = FieldAccessExtern.getExternInfo(context, new HxbTypedExpr(f, TFun(params, ret), expr.pos));
        var wanted = expr.t;
        if (!TypeHelper.compare(expr.t, ret)) {
            if (ext.field?.type != null) {
                var v = switch ext.field.type {
                    case TFun(_, x): x;
                    case _: ext.field.type;
                }

                if (TypeHelper.compare(ret, v)) {
                    if (isNonExternField(ext) && (TypeHelper.goEraseType(v).match(TDynamicAny | TDynamic(_)) || isClassDowncast(v, wanted))) {
                        var castExpr = TypeHelper.reconcile(wanted, expr, v);
                        if (castExpr != null) {
                            expr.expr = castExpr.expr;
                            context.submitNode(expr, true, 1);
                            return;
                        }
                    }

                    // the return type reported is wrong
                    expr.t = ret;
                    return;
                }
            }

            if (TypeHelper.goEraseType(ret).match(TDynamicAny | TDynamic(_))
                && !TypeHelper.goEraseType(wanted).match(TDynamicAny | TDynamic(_))) {
                var castExpr = TypeHelper.reconcile(wanted, expr, ret);
                if (castExpr != null) {
                    expr.expr = castExpr.expr;
                    context.submitNode(expr, true, 1);
                    return;
                }
            }

            var o = ExprHelper.createCast(expr, ret);
            expr.expr = o.expr;
            expr.t = o.t;
            context.submitNode(expr, true, 1);
            return;
        }

        var castExpr = TypeHelper.reconcile(expr.t, expr, declaredReturn(f, ext));
        if (castExpr != null) {
            expr.expr = castExpr.expr;
            context.submitNode(expr, true, 1);
        }
    }

    function isClassDowncast(emitted: HxbType, wanted: HxbType): Bool {
        return switch [TypeHelper.follow(context, emitted), TypeHelper.follow(context, wanted)] {
            case [TInst(a, _), TInst(b, _)]: a.name != "Array" && b.name != "Array" && a.dotPath() != b.dotPath();
            case _: false;
        }
    }

    function isNonExternField(ext: { kind: ExternKind, ?field: hxb.HxbClassField }): Bool {
        return ext != null && ext.field != null && ext.kind.match(ExNone)
            && (ext.field.flags & hxb.flags.HxbClassFieldFlag.CfExtern) == 0;
    }

    function declaredReturn(callee: hxb.Typed.HxbTypedExprDef, ext: { kind: ExternKind, ?field: hxb.HxbClassField }): Null<hxb.HxbType> {
        return switch callee {
            case TLocal({ type: TFun(_, ret) }): ret;
            case _:
                if (isNonExternField(ext)) {
                    switch ext.field.type {
                        case TFun(_, ret): ret;
                        case _: null;
                    }
                } else {
                    null;
                }
        }
    }

}
