package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.Typed.HxbVar;
import hxb.Typed.HxbVarKind;
import hx2go.util.ExprHelper;
import hx2go.util.TypeHelper;
import hx2go.normaliser.Semantics;
import hx2go.normaliser.ExprCopy;
import hxb.HxbType;
import hxb.Pos;

class FloatMod extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TBinop(OpAssignOp(OpMod) | OpMod, _, _): Semantics.isFloatType(context, expr.t);
            case _: false;
        }
    }

    function captureValue(e: HxbTypedExpr, pre: Array<HxbTypedExpr>): HxbTypedExpr {
        // A compound assignment must evaluate an object/index only once.
        // Capture the original expression before reading and writing the lvalue.
        var variable = new HxbVar(-1, 'hx_mod_target_${context.nextTempId()}',
            VUser(TVOLocalVariable), 0, [], e.pos, e.t);
        pre.push(new HxbTypedExpr(TVar(variable, e), TVoid, e.pos));
        return new HxbTypedExpr(TLocal(variable), variable.type, e.pos);
    }

    function captureLeftValue(e: HxbTypedExpr, pre: Array<HxbTypedExpr>): HxbTypedExpr {
        return switch e.expr {
            case TField(receiver, field) if (!receiver.expr.match(TTypeExpr(_) | TConst(TThis | TSuper))):
                new HxbTypedExpr(TField(captureValue(receiver, pre), field), e.t, e.pos);
            case TArray(array, index):
                new HxbTypedExpr(TArray(captureValue(array, pre), captureValue(index, pre)), e.t, e.pos);
            case TParenthesis(inner) | TMeta(_, inner):
                captureLeftValue(inner, pre);
            case _: e;
        }
    }

    function mod(left: HxbTypedExpr, right: HxbTypedExpr, t: HxbType, pos: Pos): HxbTypedExpr {
        var leftExpr = TypeHelper.compare(left.t, TFloat) ? left : ExprHelper.createCast(left, TFloat);
        var rightExpr = TypeHelper.compare(right.t, TFloat) ? right : ExprHelper.createCast(right, TFloat);
        var call = ExprHelper.createUntyped('math.Mod({0}, {1})', [leftExpr, rightExpr]);
        call.t = TFloat;
        call.pos = pos;
        // math.Mod works in float64; convert a narrower float result back.
        return Semantics.isFloatType(context, t) && context.goType(t) != "float64"
            ? ExprHelper.createCast(call, t)
            : call;
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TBinop(OpMod, left, right):
                context.defineImport(frame, "math");
                var result = mod(left, right, expr.t, expr.pos);
                expr.expr = result.expr;
                context.submitNode(expr, true, 1);
            case TBinop(OpAssignOp(OpMod), left, right):
                context.defineImport(frame, "math");
                var pre = [];
                var target = captureLeftValue(left, pre);
                var rhs = mod(ExprCopy.copy(target), right, expr.t, expr.pos);
                var assign = new HxbTypedExpr(TBinop(OpAssign, target, rhs), expr.t, expr.pos);
                expr.expr = pre.length == 0 ? assign.expr : TBlock(pre.concat([assign]));
                context.submitNode(expr, true, 1);
            case _:
        }
    }
}
