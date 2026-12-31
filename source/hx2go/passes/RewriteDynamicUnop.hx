package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.HxbModuleType;
import hxb.Typed.HxbTypedExprDef;
import hxb.HxbType;
import hx2go.util.ExprHelper;
import hxb.Typed.HxbVar;
import hxb.Ast.HxbUnop;
import hxb.Ast.HxbBinop;

class RewriteDynamicUnop extends CompilerPass { // only for OpIncrement / OpDecrement

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TUnop(OpNeg, _, _): true;
            case TUnop(OpIncrement | OpDecrement, _, _): true;
            case _: false;
        }
    }

    public function unopToBinop(op: HxbUnop): HxbBinop {
        return switch op {
            case OpIncrement: OpAdd;
            case OpDecrement: OpSub;
            case OpNeg: OpMult;
            case _: throw "bad dyn unop";
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        var wantedType = expr.t;
        var castBack = false;

        switch expr.expr {
            case TUnop(_, _, { t: TDynamic(_) | TDynamicAny }):
                // skip

            case TUnop(op, postFix, { expr: TCast(inner = { t: TDynamic(_) | TDynamicAny }, null) }):
                expr.expr = TUnop(op, postFix, inner);
                castBack = wantedType != null && !wantedType.match(TDynamic(_) | TDynamicAny);

            case _: return;
        }

        var tmp = new HxbVar(
            -1,
            'hx_dyn_unop_${context.nextTempId()}',
            VUser(TVOLocalVariable),
            0,
            [],
            expr.pos,
            TDynamicAny
        );

        var tmp_ident = () -> new HxbTypedExpr(TLocal(tmp), tmp.type, tmp.pos);
        var assign_op = (e: HxbTypedExpr, op: HxbUnop) -> {
            var op = unopToBinop(op);
            var constInt = op == OpMult ? -1 : 1;
            return new HxbTypedExpr(TBinop(OpAssignOp(op), e, new HxbTypedExpr(TConst(TInt(constInt)), TInt, expr.pos)), expr.t, expr.pos);
        }

        var o = switch expr.expr {
            case TUnop(op, true, e):
                new HxbTypedExpr(TBlock([
                    new HxbTypedExpr(TVar(tmp, hx2go.normaliser.ExprCopy.copy(e)), TVoid, expr.pos),
                    assign_op(hx2go.normaliser.ExprCopy.copy(e), op),
                    tmp_ident()
                ]), TDynamicAny, expr.pos);

            case TUnop(op, false, e):
                assign_op(hx2go.normaliser.ExprCopy.copy(e), op);

            case _: return;
        }

        if (castBack) {
            o = new HxbTypedExpr(TCast(o, null), wantedType, expr.pos);
        }

        expr.expr = o.expr;
        expr.t = o.t;

        context.submitNode(expr, true);
    }

}