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
import hxb.flags.HxbClassFieldFlag;
import hxb.Typed.HxbVar;

class RewriteResultCreation extends CompilerPass {

    private static var resultId: Int = 0;

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr {
            case { expr: TCast({ t: TEnum({ name: "ResultKind", pack: ["go"] }, _), expr: TCall({ expr: TField({ expr: TTypeExpr(MTEnum({ name: 'ResultKind', pack: ['go'] })) }, _) }, _) }, _), t: TAbstract({ name: 'Result', pack: ['go'] }, _) }: true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TCast({ t: _, expr: TCall({ expr: TField(_, FEnum(_, field)) }, [value]) }, _): {
                expr.expr = ExprHelper.createUntyped('${context.getWriter().types.writeHxbType(expr.t)}{ ${field.name == "Ok" ? "Result" : "Error"}: {0} }', [value]).expr;
            }

            case _: false;
        }
    }

}