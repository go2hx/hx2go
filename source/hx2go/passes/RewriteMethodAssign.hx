package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.Typed.HxbVar;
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
import hxb.HxbType;
import hxb.Typed.HxbTypedExprDef;
import hxb.HxbClassField;

class RewriteMethodAssign extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TBinop(OpAssign, { expr: TField(_, FInstance(_)) }, { t: TFun(_) }): true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TBinop(OpAssign, { expr: TField(e, FInstance(tp, p, cf)), t: ft }, ae): {
                var m = context.resolve(tp);
                if (m == null) {
                    return;
                }

                var current: HxbClass = switch m {
                    case MClass(x): x;
                    case _: return;
                }

                var fields = current.fields.filter(f -> f.kind.match(KMethod(MethDynamic)) && f.name == cf.name);
                if (fields.length == 0) {
                    return;
                }

                if (current.flags & HxbClassFlag.CInterface != 0) {
                    var vtable = ExprHelper.createUntyped('({0}).VTable', [hx2go.normaliser.ExprCopy.copy(e)]);
                    vtable.t = TDynamicAny;

                    var call = ExprHelper.createCallStatic(context, { name: 'HxDynamic', moduleName: 'HxDynamic', pack: ['go', 'haxe'] }, 'setField', [
                        vtable,
                        new HxbTypedExpr(TConst(TString(cf.name)), TString, expr.pos),
                        ae
                    ]);

                    expr.expr = call.expr;
                    context.submitNode(expr, true, 1);

                    return;
                }

                expr.expr = TBinop(
                    OpAssign,
                    new HxbTypedExpr(
                        TField(
                            hx2go.normaliser.ExprCopy.copy(e),
                            FInstance(tp, p, {
                                owner: cf.owner,
                                kind: cf.kind,
                                name: '${StringConversions.nameToFieldName(cf.name)}_Dyn',
                                depth: cf.depth
                            })
                        ),
                        ft,
                        expr.pos
                    ),
                    ae
                );
            };

            case _: null;
        }
    }

}