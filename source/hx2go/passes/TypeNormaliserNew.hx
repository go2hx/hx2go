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

class TypeNormaliserNew extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TNew(_): true;
            case TField({ expr: TNew(tp, _, _) }, FInstance(_)): isGoStruct(tp);
            case _: false;
        }
    }

    function isGoStruct(tp: hxb.TypePath): Bool {
        return switch context.resolve(tp) {
            case MClass(cls): cls.flags & HxbClassFlag.CExtern != 0 && cls.meta.filter(m -> m.name == ":structInit").length != 0;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TField(e, access):
                expr.expr = TField(new HxbTypedExpr(ExprHelper.createUntyped("(&{0})", [e]).expr, e.t, e.pos), access);

            case TNew(tp, typeParams, el): {
                var mt = context.resolve(tp);
                if (mt == null) {
                    return;
                }

                var cls = switch mt {
                    case MClass(x): x;
                    case _: null;
                }

                if (cls == null) {
                    return;
                }

                if (cls.constructor == null) {
                    return;
                }

                switch cls.constructor.type {
                    case TFun(params, _):
                        if (cls.flags & HxbClassFlag.CExtern != 0 && cls.meta.filter(m -> m.name == ":structInit").length != 0) {
                            var argStr = [];
                            var keptArgs = [];
                            for (idx in 0...el.length) {
                                // cast each arg to the actual Go struct field type
                                var arg = el[idx];
                                var field = cls.fields.filter(f -> f.name == params[idx].name)[0];

                                if (TypeHelper.isNullConst(arg)) {
                                    continue;
                                }

                                if (field != null && arg.t != null && !TypeHelper.compare(arg.t, field.type)) {
                                    var c = ExprHelper.createCast(arg, field.type);
                                    arg.expr = c.expr;
                                    arg.t = c.t;
                                    context.submitNode(arg, true);
                                }
                                argStr.push('${StringConversions.toPascalCase(params[idx].name)}: {${keptArgs.length}}');
                                keptArgs.push(arg);
                            }

                            expr.expr = ExprHelper.createUntyped('${context.goModuleType(tp, typeParams)}{ ${argStr.join(", ")} }', keptArgs).expr;
                            return;
                        }

                    case _: null;
                }

                switch expr.t {
                    case TAbstract({ name: "Value", pack: ["go"] }, params):  // forwarded constructor but with type mismatch due to Value<T>
                        var oldType = expr.t;
                        expr.t = params[0];
                        expr.expr = ExprHelper.createUntyped("(*{0})", [hx2go.normaliser.ExprCopy.copy(expr)]).expr; // TODO: can be optimized in the future, but go is likely to optimise this away anyway...
                        expr.t = oldType; // ugly hack

                        context.submitNode(expr, true);

                    case _: null;
                }
            }

            case _: null;
        }
    }

}