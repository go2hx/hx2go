package hx2go.passes;

import hxb.tools.TypeTools;
import hxb.Typed.HxbTypedExpr;
import hxb.HxbModuleType;
import hx2go.util.TypeHelper;
import hx2go.util.ExprHelper;
import hx2go.normaliser.Semantics;
import hxb.Ast.HxbBinop;
import hxb.HxbType;
import haxe.runtime.Copy;
import hxb.Typed.HxbTypedExprDef;
import hxb.Typed.HxbVar;
import hxb.Typed.HxbVarKind;

class CastNullableFrom extends CompilerPass {

    private static var nullableId: Int = 0;

    public function match(expr: HxbTypedExpr): Bool {
        if (expr.t == null) {
            return false;
        }

        return switch expr.expr {
            case TCast(e, null) if (Semantics.isNullableExpr(context, e)): true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TCast(e, _) if (!expr.t.match(TVoid) && !expr.t.match(TAbstract({ pack: [], name: "Null" }, _)) && Semantics.isNullableExpr(context, e)): {
                if (e.t == null) {
                    return;
                }

                var o = ExprHelper.createUntyped('({0}).Value', [e]);
                var type = Semantics.getNullableType(context, e.t);
                if (type == null) {
                    type = e.t;
                }

                o.t = type;

                var isString = Semantics.isStringType(context, expr.t) && !Semantics.isStringType(context, type);
                if (expr.t.match(TDynamic(_) | TDynamicAny) || isString) {
                    var tmp = new HxbVar(
                        -1,
                        'hx_nullable_f${nullableId++}',
                        VUser(TVOLocalVariable),
                        0,
                        [],
                        e.pos,
                        e.t
                    );

                    var tmp_local = new HxbTypedExpr(
                        TLocal(tmp),
                        e.t,
                        e.pos
                    );

                    var value = ExprHelper.createUntyped('({0}).Value', [tmp_local]);
                    var fallback = new HxbTypedExpr(TConst(TNull), expr.t, expr.pos);
                    if (isString) {
                        value.t = type;
                        value = ExprHelper.createCast(value, expr.t);
                        context.submitNode(value, true);
                        fallback = new HxbTypedExpr(TConst(TString("null")), expr.t, expr.pos);
                    }

                    o = new HxbTypedExpr(TBlock([
                        new HxbTypedExpr(
                            TVar(tmp, e),
                            e.t,
                            expr.pos
                        ),
                        new HxbTypedExpr(
                            TIf(
                                new HxbTypedExpr(
                                    TBinop(
                                        OpEq,
                                        ExprHelper.createUntyped('({0}).Valid', [tmp_local]),
                                        new HxbTypedExpr(
                                            TConst(TBool(true)),
                                            TBool,
                                            expr.pos
                                        )
                                    ),
                                    TBool,
                                    expr.pos
                                ),
                                value,
                                fallback
                            ),
                            expr.t,
                            expr.pos
                        )
                    ]), expr.t, expr.pos);
                } else if (!TypeHelper.compare(type, expr.t)) {
                    o = ExprHelper.createCast(o, expr.t);
                    context.submitNode(o, true);
                }

                expr.expr = o.expr;
            }

            case _: null;
        }
    }

}