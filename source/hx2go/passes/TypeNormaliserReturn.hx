package hx2go.passes;

import hxb.tools.TypeTools;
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
import hxb.tools.TypedExprTools;
import hxb.Typed.HxbTFunc;

class TypeNormaliserReturn extends CompilerPass {

    var returnsFrame: Null<ContextFrame> = null;
    var returnFunctions: haxe.ds.ObjectMap<HxbTypedExpr, Null<HxbTFunc>> = new haxe.ds.ObjectMap();

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TReturn(e): true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TReturn(e) if (e?.t != null):
                castReturn(expr, e, enclosingReturnType(frame, expr));

            case _: null;
        }
    }

    function castReturn(expr: HxbTypedExpr, e: HxbTypedExpr, want: Null<HxbType>): Void {
        if (want != null && want != TVoid && !TypeHelper.compare(e.t, want)) {
            var o = ExprHelper.createCast(e, want);
            expr.expr = TReturn(o);
            forgetReturns(e);
            castNested(o);
            context.submitNode(expr, true, 1);
        }
    }

    function castNested(node: HxbTypedExpr): Void {
        switch node.expr {
            case TFunction(fn): castReturns(fn.expr, fn.t);
            case _: TypedExprTools.iter(node, castNested);
        }
    }

    function castReturns(node: HxbTypedExpr, want: HxbType): Void {
        switch node.expr {
            case TFunction(fn): castReturns(fn.expr, fn.t);
            case TReturn(e) if (e?.t != null && want != null && want != TVoid && !TypeHelper.compare(e.t, want)): castReturn(node, e, want);
            case _: TypedExprTools.iter(node, c -> castReturns(c, want));
        }
    }

    function enclosingReturnType(frame: ContextFrame, target: HxbTypedExpr): Null<HxbType> {
        var fieldRet = switch frame.field.type {
            case TFun(_, want): want;
            case _: null;
        };

        var root = frame.field?.expr?.expr;
        if (root == null || root == target) {
            return fieldRet;
        }

        if (frame != returnsFrame) {
            returnsFrame = frame;
            returnFunctions = new haxe.ds.ObjectMap();
            TypedExprTools.iter(root, c -> collectReturns(c, null));
        }

        if (!returnFunctions.exists(target)) {
            return fieldRet;
        }

        return returnFunctions.get(target)?.t ?? fieldRet;
    }

    function forgetReturns(node: HxbTypedExpr): Void {
        if (node.expr.match(TReturn(_))) returnFunctions.remove(node);
        TypedExprTools.iter(node, forgetReturns);
    }

    function collectReturns(node: HxbTypedExpr, enclosing: Null<HxbTFunc>): Void {
        var inner = switch node.expr {
            case TReturn(_):
                if (!returnFunctions.exists(node)) returnFunctions.set(node, enclosing);
                enclosing;
            case TFunction(fn): fn;
            case _: enclosing;
        };

        TypedExprTools.iter(node, c -> collectReturns(c, inner));
    }

}