package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.HxbModuleType;
import hx2go.util.TypeHelper;
import hx2go.util.ExprHelper;
import hx2go.normaliser.Semantics;
import hxb.Ast.HxbBinop;
import hxb.HxbType;

class FloatMod extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TBinop(OpAssignOp(OpMod) | OpMod, _, _): Semantics.isFloatType(context, expr.t);
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        var op = null;
        var right = null;
        var left = null;
        var o = switch expr.expr {
            case TBinop(b_op, b_left, b_right):
                op = b_op;
                right = b_right;
                left = b_left;
                context.defineImport(frame, "math");
                var modCall = ExprHelper.createUntyped('math.Mod({0}, {1})', [
                    ExprHelper.createCast(b_left, TFloat),
                    ExprHelper.createCast(hx2go.normaliser.ExprCopy.copy(b_right), TFloat)
                ]);
                modCall.t = TFloat;
                switch TypeHelper.follow(context, expr.t) {
                    case TAbstract({ pack: [], name: "Single" }, _) | TAbstract({ pack: ["go"], name: "Float32" }, _):
                        ExprHelper.createCast(modCall, expr.t);
                    case _:
                        modCall;
                }
            case _: expr;
        }
        if (op.match(OpAssignOp(OpMod))) {
            expr.expr = TBinop(OpAssign, hx2go.normaliser.ExprCopy.copy(left), o);
            context.submitNode(expr, true);
        }else{
            expr.expr = o.expr;
            expr.t = o.t;
        }
    }

}