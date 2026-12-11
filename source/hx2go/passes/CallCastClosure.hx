package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.HxbType;
import hx2go.util.ExprHelper;
import hx2go.util.TypeHelper;

class CallCastClosure extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TCall({ expr: TField(_) | TCast(_, null) }, _): true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TCall(callee = { expr: TCast(fn, null), t: to }, args) if (fn.t != null && to != null):
                switch [TypeHelper.follow(context, fn.t), TypeHelper.follow(context, to)] {
                    case [TFun(fromArgs, fromRet), TFun(_, toRet)]:
                        if (fromArgs.length != args.length || Lambda.exists(fromArgs, a -> a.opt) || (fromRet.match(TVoid) && !toRet.match(TVoid))) {
                            return;
                        }

                        var callArgs: Array<HxbTypedExpr> = [];
                        for (i in 0...args.length) {
                            if (args[i].t == null || TypeHelper.compare(args[i].t, fromArgs[i].t)) {
                                callArgs.push(args[i]);
                            } else {
                                var castExpr = new HxbTypedExpr(TCast(args[i], null), fromArgs[i].t, args[i].pos);
                                callArgs.push(castExpr);
                                context.submitNode(castExpr, false, 1);
                            }
                        }

                        callee.expr = TConst(TNull);

                        var call = new HxbTypedExpr(TCall(fn, callArgs), fromRet, expr.pos);
                        if (fromRet.match(TVoid) || TypeHelper.compare(fromRet, toRet)) {
                            expr.expr = call.expr;
                            context.submitNode(expr, false, 1);
                        } else {
                            expr.expr = TCast(call, null);
                            context.submitNode(expr, false, 1);
                            context.submitNode(call, false, 1);
                        }

                    case _: null;
                }

            case _: null;
        }
    }

}
