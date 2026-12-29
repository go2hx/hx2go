package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.HxbModuleType;
import hxb.Typed.HxbTypedExprDef;
import hxb.Typed.HxbFieldAccess;
import hx2go.util.ExprHelper;

class RewriteGoBuiltinCreation extends CompilerPass {

    static final BUILTINS: Map<String, String> = [
        "Chan" => "make(%T, {0})",
        "Slice" => "make(%T, {0})",
        "Map" => "%T{}",
    ];

    static final SET_BUILTINS: Map<String, Bool> = [
        "Slice" => true,
        "GoArray" => true,
        "Map" => true,
    ];

    public function match(expr: HxbTypedExpr): Bool {
        return moduleOf(expr) != null || isSetBuiltin(expr);
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        if (isSetBuiltin(expr)) {
            var params = switch expr.expr {
                case TCall(_, el): el;
                case _: [];
            }
            var o = ExprHelper.createUntyped("{0}[{1}] = {2}", params);
            expr.expr = o.expr;
            expr.t = TVoid;
            return;
        }

        var module = moduleOf(expr);
        if (module == null) return;

        var params = switch expr.expr {
            case TCall(_, el): el;
            case _: [];
        }

        var goType = context.goType(expr.t);
        var template = StringTools.replace(BUILTINS[module], "%T", goType);

        var forward = template.indexOf("{0}") != -1 ? params : [];
        var o = ExprHelper.createUntyped(template, forward);

        expr.expr = o.expr;
        expr.t = o.t;
    }

    static function isSetBuiltin(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TCall({ expr: TField(_, FStatic({ name: name, moduleName: module, pack: ['go'] }, { name: '_set' })) }, _)
                if (name == module + "_Impl_" && SET_BUILTINS.exists(module)): true;
            case _: false;
        }
    }

    static function moduleOf(expr: HxbTypedExpr): Null<String> {
        return switch expr.expr {
            case TCall({ expr: TField(_, FStatic({ name: name, moduleName: module, pack: ['go'] }, { name: '_create' })) }, _)
                if (name == module + "_Impl_" && BUILTINS.exists(module)): module;
            case _: null;
        }
    }

}
