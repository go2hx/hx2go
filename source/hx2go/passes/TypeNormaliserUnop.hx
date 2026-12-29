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
import hxb.HxbType;
import haxe.runtime.Copy;
import hx2go.util.TypeHelper;
import hx2go.normaliser.Semantics;

class TypeNormaliserUnop extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TUnop(_, _, e): true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
			case TUnop(op = OpNot | OpNeg | OpNegBits, postFix, e) if (Semantics.isNullableType(context, expr.t)):
				var inner = new HxbTypedExpr(TUnop(op, postFix, e), Semantics.getNullableType(context, expr.t), expr.pos);
				expr.expr = TCast(inner, null);
				context.submitNode(expr, true);

			case TUnop(op, _, e):
				if (!TypeHelper.compare(e.t, expr.t)) {
					switch op {
						case OpNeg, OpNot, OpNegBits:
							var o = ExprHelper.createCast(e, expr.t);
							e.expr = o.expr;
							e.t = o.t;
							context.submitNode(e, true);
						case OpIncrement, OpDecrement:
							// can't cast a normal Go value before an increment/decrement operation
							// but do need to cast nullable types
							if (Semantics.isNullableType(context, e.t)) {
								var o = ExprHelper.createCast(e, expr.t);
								e.expr = o.expr;
								e.t = o.t;
								context.submitNode(e, true);
							}
						case _:
					}
				}
            case _: null;
        }
    }

}