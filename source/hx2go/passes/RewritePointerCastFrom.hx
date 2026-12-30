package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.HxbModuleType;
import hxb.Typed.HxbTypedExprDef;
import hxb.HxbType;
import hx2go.util.ExprHelper;
import hx2go.util.TypeHelper;
import haxe.runtime.Copy;

class RewritePointerCastFrom extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        if (expr.t == null) {
            return false;
        }

        if (expr.expr.match(TCast({ t: null }, _))) {
            return false;
        }

        return switch [expr.expr, expr.t] {
            case [TCast({ t: TAbstract({ name: "Pointer", pack: ["go"] }, params) }, _), t] if (TypeHelper.compare(params[0], t)): true;
            case [TCast({ t: t }, _), TAbstract({ name: "Value", pack: ["go"] }, params)] if (TypeHelper.compare(TypeHelper.goEraseType(params[0]), t) && TypeHelper.goEraseType(params[0]).match(TInst(_))): true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        if (!match(expr)) {
            return;
        }

        switch expr.expr {
            case TCast(e, _): {
                var o = ExprHelper.createUntyped("(*{0})", [e]);
                expr.expr = o.expr;
            }

            case _: null;
        }
    }

}