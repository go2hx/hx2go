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

class SwitchDefault extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return expr.expr.match(TFunction(_));
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TFunction(tf) if (!tf.t.match(TVoid)): addDefault(tf.expr);
            case _: null;
        }
    }

    function addDefault(expr: HxbTypedExpr): Void {
        switch expr.expr {
            case TBlock(exprs) if (exprs.length > 0):
                addDefault(exprs[exprs.length - 1]);

            case TReturn(e) if (e != null):
                addDefault(e);

            case TParenthesis(e) | TMeta(_, e):
                addDefault(e);

            case TIf(_, eif, eelse) if (eelse != null):
                addDefault(eif);
                addDefault(eelse);

            case TTry(e, catches):
                addDefault(e);
                for (c in catches) addDefault(c.expr);

            case TSwitch(subject, cases, edef):
                for (c in cases) addDefault(c.expr);

                if (edef != null) {
                    addDefault(edef);
                    return;
                }

                var paths = [for (c in cases) Semantics.allPathsReturn(c.expr)];
                if (paths.length == 0 || paths.filter(p -> !p.allPathsReturn).length != 0 || paths.filter(p -> !p.isVoidType).length == 0) {
                    return;
                }

                var o = new HxbTypedExpr(TThrow(ExprHelper.createUntyped('"unreachable"', [])), TVoid, null);
                context.submitNode(o, true);
                expr.expr = TSwitch(subject, cases, o);

            case _: null;
        }
    }

}