package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.HxbModuleType;
import hxb.Typed.HxbTypedExprDef;
import hxb.HxbType;
import hx2go.util.ExprHelper;
import hxb.Typed.HxbVar;
import hxb.Ast.HxbUnop;
import hxb.Ast.HxbBinop;

class RewriteDynamicNeg extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TUnop(OpNeg, _, { t: TDynamic(_) | TDynamicAny }): true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        var o = switch expr.expr {
            case TUnop(OpNeg, _, e):
                new HxbTypedExpr(TBinop(OpMult, e, new HxbTypedExpr(TConst(TInt(-1)), TInt, expr.pos)), expr.t, expr.pos);
            default:
                expr;
        }
        
        expr.expr = o.expr;
        expr.t = o.t;

        context.submitNode(expr, true);
    }

}