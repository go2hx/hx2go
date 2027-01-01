package hx2go.passes;

import hxb.tools.TypeTools;
import hxb.Typed.HxbTypedExpr;
import hxb.HxbModuleType;
import hxb.Typed.HxbTypedExprDef;
import hxb.HxbType;
import hx2go.util.ExprHelper;
import hx2go.util.TypeHelper;
import hx2go.normaliser.Semantics;
import hxb.Typed.HxbVar;
import hxb.Typed.HxbVarKind;
import haxe.runtime.Copy;

class CastNullableTo extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        if (expr.t == null) {
            return false;
        }

        return switch [expr.expr, expr.t] {
            case [
                TCast(_, _),
                TAbstract({ name: "Null", pack: [] }, _)
            ]: true;

            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        var ot = switch expr.t {
            case TAbstract({ name: "Null", pack: [] }, p): p[0];
            case _: return;
        };

        var eValid = new HxbTypedExpr(
            TConst(TBool(true)),
            TBool,
            null
        );

        switch expr.expr {
            case TCast(e, _) if (e.expr.match(TConst(TInt(_) | TFloat(_) | TString(_) | TBool(_))) && Semantics.isNullableType(context, e.t)):
                e.t = ot;
            case _:
        }

        var o = switch expr.expr {
            case TCast(e, _): switch e.t {
                case TAbstract({ name: "Null", pack: [] }, _): {
                    var tmp = new HxbVar(
                        -1,
                        'hx_nullable_t${context.nextTempId()}',
                        VUser(TVOLocalVariable),
                        0,
                        [],
                        e.pos,
                        e.t
                    );

                    var tmp_ident = new HxbTypedExpr(
                        TLocal(tmp),
                        tmp.type,
                        e.pos
                    );

                    var o = ExprHelper.createCast(tmp_ident, ot);
                    context.submitNode(o, true);

                    new HxbTypedExpr(TBlock([
                        new HxbTypedExpr(TVar(tmp, e), TVoid, e.pos),
                        ExprHelper.createUntyped('${context.goType(expr.t)}{ Value: {0}, Valid: ({1}).Valid }', [o, tmp_ident])
                    ]), expr.t, expr.pos);
                }

                case TDynamic(_) | TDynamicAny: {
                    var tmp = new HxbVar(
                        -1,
                        'hx_nullable_t${context.nextTempId()}',
                        VUser(TVOLocalVariable),
                        0,
                        [],
                        e.pos,
                        e.t
                    );

                    var tmp_ident = new HxbTypedExpr(
                        TLocal(tmp),
                        tmp.type,
                        e.pos
                    );

                    var o = tmp_ident;
                    if (!TypeHelper.compare(o.t, ot)) {
                        o = ExprHelper.createCast(o, ot);
                        context.submitNode(o, true);
                    }

                    new HxbTypedExpr(TBlock([
                        new HxbTypedExpr(TVar(tmp, e), TVoid, e.pos),
                        new HxbTypedExpr(TIf(
                            new HxbTypedExpr(TBinop(
                                OpEq,
                                tmp_ident,
                                new HxbTypedExpr(TConst(TNull), expr.t, expr.pos)
                            ), TBool, expr.pos),
                            ExprHelper.createNullNullable(context, expr.t),
                            ExprHelper.createUntyped('${context.goType(expr.t)}{ Value: {0}, Valid: true }', [o])
                        ), expr.t, expr.pos)
                    ]), expr.t, expr.pos);
                }

                case _ if (e.expr.match(TArray(_, _)) && TypeHelper.compare(e.t, ot)): {
                    var nullType = context.goType(expr.t);
                    switch e.expr {
                        case TArray(arr, idx): {
                            if (TypeHelper.follow(context, arr.t).match(TDynamic(_) | TDynamicAny)) {
                                var call = ExprHelper.createCallStatic(context,
                                    {name: 'HxDynamic', moduleName: 'HxDynamic', pack: ['go', 'haxe']},
                                    'getArrayIndex', [arr, idx]);
                                call.t = TDynamicAny;
                                expr.expr = TCast(call, null);
                                context.submitNode(expr, true);
                                return;
                            }
                            context.submitNode(arr, true);
                            context.submitNode(idx, true);

                            var arrTmp = new HxbVar(-1, 'hx_nullable_a${context.nextTempId()}', VUser(TVOLocalVariable), 0, [], e.pos, arr.t);
                            var idxTmp = new HxbVar(-1, 'hx_nullable_i${context.nextTempId()}', VUser(TVOLocalVariable), 0, [], e.pos, idx.t);

                            var arrIdent = new HxbTypedExpr(TLocal(arrTmp), arrTmp.type, e.pos);
                            var idxIdent = new HxbTypedExpr(TLocal(idxTmp), idxTmp.type, e.pos);

                            var cond = ExprHelper.createUntyped('{1} >= 0 && {1} < {0}.Len()', [arrIdent, idxIdent]);
                            var hit = ExprHelper.createUntyped('$nullType{ Value: {0}.Get({1}), Valid: true }', [arrIdent, idxIdent]);
                            var miss = ExprHelper.createNullNullable(context, expr.t);

                            new HxbTypedExpr(TBlock([
                                new HxbTypedExpr(TVar(arrTmp, arr), TVoid, e.pos),
                                new HxbTypedExpr(TVar(idxTmp, idx), TVoid, e.pos),
                                new HxbTypedExpr(TIf(cond, hit, miss), expr.t, expr.pos)
                            ]), expr.t, expr.pos);
                        }

                        case _: expr;
                    }
                }

                case _: {
                    var o = e;
                    if (!TypeHelper.compare(o.t, ot)) {
                        o = ExprHelper.createCast(o, ot);
                        context.submitNode(o, true);
                    }

                    if (Semantics.isStringType(context, ot)) {
                        ExprHelper.createUntyped('HxNullableString({0})', [o]);
                    } else {
                        ExprHelper.createUntyped('${context.goType(expr.t)}{ Value: {0}, Valid: true }', [o]);
                    }
                }
            }

            case _: expr;
        }

        expr.expr = o.expr;
    }

}