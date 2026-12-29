package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.HxbModuleType;
import hx2go.util.TypeHelper;
import hx2go.util.ExprHelper;
import hx2go.normaliser.Semantics;
import hxb.Ast.HxbBinop;
import hxb.HxbType;
import hxb.Typed.HxbVar;
import hxb.Typed.HxbVarKind;

class NullableCompare extends CompilerPass {

    function hoist(e: HxbTypedExpr, pre: Array<HxbTypedExpr>): Void {
        if (!Semantics.hasSideEffects(e)) {
            return;
        }

        var tmp = new HxbVar(-1, 'hx_cmp_${context.nextTempId()}', VUser(TVOLocalVariable), 0, [], e.pos, e.t);
        pre.push(new HxbTypedExpr(TVar(tmp, hx2go.normaliser.ExprCopy.copy(e)), TVoid, e.pos));
        e.expr = TLocal(tmp);
    }

    function withPre(expr: HxbTypedExpr, pre: Array<HxbTypedExpr>): Void {
        if (pre.length > 0) {
            expr.expr = TBlock(pre.concat([new HxbTypedExpr(expr.expr, TBool, expr.pos)]));
        }
    }

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TBinop(OpEq | OpNotEq | OpGt | OpGte | OpLt | OpLte, left, right):
                Semantics.isNullableExpr(context, left) || Semantics.isNullableExpr(context, right);

            case _: false;
        }
    }

    function nullableCastInner(e: HxbTypedExpr): Null<HxbTypedExpr> {
        return switch e.expr {
            case TCast(inner, _) | TParenthesis(inner): Semantics.isNullableExpr(context, inner) ? inner : nullableCastInner(inner);
            case _: null;
        }
    }

    public function executeSide(right: HxbTypedExpr, left: HxbTypedExpr): Void {
        var boxed = Semantics.isNullableExpr(context, left);

        switch right.expr {
            case TConst(TNull):
                var inner = boxed ? null : nullableCastInner(left);
                var local_cmp = hx2go.normaliser.ExprCopy.copy(inner ?? left);
                left.expr = if (boxed || inner != null) {
                    ExprHelper.createUntyped("({0}).Valid", [local_cmp]).expr;
                } else switch left.t {
                    case t if (Semantics.isIntegerType(context, t) || Semantics.isFloatType(context, t) || Semantics.isBoolType(context, t)): {
                        local_cmp = ExprHelper.createCast(local_cmp, TAbstract({ pack: [], name: 'Null', moduleName: 'Null' }, [ left.t ]));
                        ExprHelper.createUntyped("({0}).Valid", [local_cmp]).expr;
                    }
                    case _: new HxbTypedExpr(TBinop(
                        OpNotEq,
                        local_cmp,
                        new HxbTypedExpr(TConst(TNull), local_cmp.t, local_cmp.pos)
                    ), TBool, left.pos).expr;
                }

                left.t = TBool;
                right.expr = TConst(TBool(false));
                right.t = TBool;
                context.submitNode(left, true);

            case TConst(_):
                var local_cmp = hx2go.normaliser.ExprCopy.copy(left);
                if (boxed) {
                    left.expr = ExprHelper.createUntyped("({0}).Value", [local_cmp]).expr;

                    var payload = Semantics.getNullableType(context, left.t);
                    if (payload != null) {
                        left.t = payload;
                    }
                } else {
                    left.expr = local_cmp.expr;
                }

                context.submitNode(left, true);

            case _: null;
        }
    }
    
    static function isDynamic(t: HxbType): Bool {
        return t != null && t.match(TDynamic(_) | TDynamicAny);
    }

    function valueOf(e: HxbTypedExpr, boxed: Bool): HxbTypedExpr {
        if (!boxed) {
            return hx2go.normaliser.ExprCopy.copy(e);
        }

        var value = ExprHelper.createUntyped("({0}).Value", [hx2go.normaliser.ExprCopy.copy(e)]);
        value.t = Semantics.getNullableType(context, e.t) ?? TDynamicAny;
        return value;
    }

    // <, <=, >, >= against null are false, unless both sides are null and the op allows equality
    function executeRelational(expr: HxbTypedExpr, op: HxbBinop, left: HxbTypedExpr, right: HxbTypedExpr): Void {
        var eq = op.match(OpGte | OpLte);
        var opStr = switch op { case OpGt: ">"; case OpGte: ">="; case OpLt: "<"; case _: "<="; }
        var raw = (template: String, args: Array<HxbTypedExpr>) -> ExprHelper.createUntyped(template, args).expr;

        if (TypeHelper.isNullConst(left) || TypeHelper.isNullConst(right)) {
            var other = TypeHelper.isNullConst(left) ? right : left;
            expr.expr = eq && Semantics.isNullableExpr(context, other)
                ? raw("!{0}.Valid", [hx2go.normaliser.ExprCopy.copy(other)])
                : TConst(TBool(false));
        } else {
            var leftBoxed = Semantics.isNullableExpr(context, left);
            var rightBoxed = Semantics.isNullableExpr(context, right);

            var pre = [];
            hoist(left, pre);
            hoist(right, pre);

            var leftValid = leftBoxed ? "({0}).Valid" : "true";
            var rightValid = rightBoxed ? "({1}).Valid" : "true";
            var args = [hx2go.normaliser.ExprCopy.copy(left), hx2go.normaliser.ExprCopy.copy(right)];

            var comparison = if (isDynamic(left.t) || isDynamic(right.t)) {
                args.push(new HxbTypedExpr(TBinop(op, valueOf(left, leftBoxed), valueOf(right, rightBoxed)), TBool, expr.pos));
                "{2}";
            } else {
                var leftValue = leftBoxed ? "({0}).Value" : "{0}";
                var rightValue = rightBoxed ? "({1}).Value" : "{1}";
                '($leftValue $opStr $rightValue)';
            }

            expr.expr = raw(
                '($leftValid && $rightValid && $comparison'
                    + (eq ? ' || (!$leftValid && !$rightValid)' : '') + ')',
                args
            );
            withPre(expr, pre);
        }

        expr.t = TBool;
        context.submitNode(expr, true, 1);
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        var left: HxbTypedExpr = null;
        var right: HxbTypedExpr = null;

        var op: HxbBinop = null;

        switch expr.expr {
            case TBinop(b_op, b_left, b_right):
                op = b_op;
                left = b_left;
                right = b_right;

            case _: return;
        }

        if (op.match(OpGt | OpGte | OpLt | OpLte)) {
            executeRelational(expr, op, left, right);
            return;
        }

        if ((isValueConst(left) && TypeHelper.isNullConst(right)) || (isValueConst(right) && TypeHelper.isNullConst(left))) {
            expr.expr = TConst(TBool(op == OpNotEq));
            expr.t = TBool;
            return;
        }

        // both sides boxed
        if (!left.expr.match(TConst(_)) && !right.expr.match(TConst(_))
            && Semantics.isNullableExpr(context, left) && Semantics.isNullableExpr(context, right)) {
            var eq = op == OpEq;
            var pre = [];
            hoist(left, pre);
            hoist(right, pre);
            var valid = e -> {
                var v = ExprHelper.createUntyped("({0}).Valid", [hx2go.normaliser.ExprCopy.copy(e)]);
                v.t = TBool;
                v;
            };

            var binop = (o: HxbBinop, l: HxbTypedExpr, r: HxbTypedExpr) -> new HxbTypedExpr(TBinop(o, l, r), TBool, expr.pos);
            expr.expr = TParenthesis(binop(
                eq ? OpBoolAnd : OpBoolOr,
                binop(op, valid(left), valid(right)),
                binop(
                    eq ? OpBoolOr : OpBoolAnd,
                    binop(OpEq, valid(left), new HxbTypedExpr(TConst(TBool(!eq)), TBool, expr.pos)),
                    hx2go.normaliser.ExprCopy.copy(expr)
                )
            ));
            expr.t = TBool;
            withPre(expr, pre);

            context.submitNode(expr, true, 1);
            return;
        }

        var leftBoxed = Semantics.isNullableExpr(context, left);
        var rightBoxed = Semantics.isNullableExpr(context, right);
        if (leftBoxed != rightBoxed && !TypeHelper.isNullConst(left) && !TypeHelper.isNullConst(right)) {
            var eq = op == OpEq;
            var pre = [];
            hoist(leftBoxed ? left : right, pre);
            var valid = ExprHelper.createUntyped("({0}).Valid", [hx2go.normaliser.ExprCopy.copy(leftBoxed ? left : right)]);
            valid.t = TBool;

            var inner = hx2go.normaliser.ExprCopy.copy(expr);
            switch inner.expr {
                case TBinop(_, l, r):
                    executeSide(l, r);
                    executeSide(r, l);
                case _:
            }

            var binop = (o: HxbBinop, l: HxbTypedExpr, r: HxbTypedExpr) -> new HxbTypedExpr(TBinop(o, l, r), TBool, expr.pos);
            expr.expr = TParenthesis(binop(
                eq ? OpBoolAnd : OpBoolOr,
                binop(OpEq, valid, new HxbTypedExpr(TConst(TBool(eq)), TBool, expr.pos)),
                inner
            ));
            expr.t = TBool;
            withPre(expr, pre);

            context.submitNode(expr, true, 1);
            return;
        }

        executeSide(left, right);
        executeSide(right, left);
    }

    static function isValueConst(e: HxbTypedExpr): Bool {
        return switch e.expr {
            case TConst(TInt(_) | TFloat(_) | TBool(_) | TString(_)): true;
            case TParenthesis(inner) | TMeta(_, inner) | TCast(inner, _): isValueConst(inner);
            case _: false;
        }
    }

}