package hx2go.passes;

import hxb.Typed.HxbTFunc;
import hxb.tools.TypedExprTools;
import hx2go.normaliser.Semantics;
import hxb.Typed.HxbTypedExpr;
import hx2go.util.TypeHelper;
import hx2go.util.ExprHelper;
import hxb.HxbType;
import hxb.HxbClassField;
import hxb.Typed.HxbTypedExprDef;
import hxb.Ast.HxbExpr;
import hx2go.passes.FieldAccessExtern.ExternKind;
import hxb.flags.HxbClassFlag;
import hx2go.normaliser.ExprCopy;
import hx2go.writers.ClassWriter;

class TypeNormaliserCall extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TCall(_) | TNew(_): true;
            case _: false;
        }
    }

    public function norm(ext: { kind: ExternKind, ?options: HxbExpr, ?left: HxbTypedExpr, ?right: String, ?field: HxbClassField }, args: Array<HxbTypedExpr>, params: Array<HxbFunArg>, expr: HxbTypedExpr, ?declared: Array<HxbFunArg>) {
        var restStart = -1;
        var restElement = TVoid;
        var isEnumCtor = expr.expr.match(TCall({ expr: TField(_, FEnum(_, _)) }, _));

        for (idx in 0...args.length) {
            var arg = args[idx];
            var param = params[idx] ?? params[params.length - 1];

            var spread = false;
            var toType = param.t;

            if (isEnumCtor && declared != null && idx < declared.length && TypeHelper.goEraseType(declared[idx].t).match(TDynamicAny | TDynamic(_)) && !Semantics.canBypassNull(context, toType)) {
                toType = TDynamicAny;
            }

            switch param.t {
                case TAbstract({ pack: ['haxe'], name: 'Rest' }, restTypeParams):
                    if (isSpreadOfRest(arg)) {
                        if (ext.kind != ExNone) {
                            spread = true;
                            restElement = restTypeParams[0];
                        }
                    } else {
                        if (restStart == -1) restStart = idx;
                        restElement = restTypeParams[0];
                        toType = restTypeParams[0];
                    }

                case _:
            }

            var changed = false;

            var callee: HxbClassField = ext.field;
            if (param.opt && arg.expr.match(TConst(TNull))
            && callee != null && callee.expr != null) {
                switch callee.expr.expr.expr {
                    case TFunction(func) if (idx < func.args.length):
                        var defaultValue:HxbTypedExpr = ExprHelper.createUntyped("nil", []); 
                        if (defaultValue != null) {
                            arg.expr = defaultValue.expr;
                            arg.t = TDynamicAny;
                            toType = TDynamicAny;
                            changed = true;
                        }
                    case _:
                }
            }

            if (spread) {
                rewriteSpreadArg(arg, restElement);
                changed = true;
            } else if (switch arg.expr {
                case TLocal(v) if (v.type != null && !TypeHelper.compare(v.type, toType)):
                    // Inlined receivers can have a base-class expression type
                    // even though the actual Go local is a derived-class pointer.
                    var converted = TypeHelper.reconcile(toType, arg, v.type);
                    if (converted == null) false
                    else {
                        arg.expr = converted.expr;
                        arg.t = converted.t;
                        true;
                    }
                case _: false;
            }) {
                changed = true;
            } else if (needsCast(arg, toType)) {
                var c = ExprHelper.createCast(arg, toType);
                if (param.opt && !isEnumCtor && !Semantics.isNullableType(context, param.t)) {
                    c.t = if (param.t.match(TFun(_))) {
                        TypeHelper.goEraseType(param.t);
                    }else{
                        TDynamicAny;
                    }
                }
                arg.expr = c.expr;
                arg.t = c.t;
                changed = true;
            } else if (declared != null) {
                // declared param may be erased func(any)bool where the arg is func(int32)bool
                var param = idx < declared.length ? declared[idx] : declared[declared.length - 1];
                var castExpr = TypeHelper.reconcile(param.t, arg, arg.t);
                if (castExpr != null) {
                    arg.expr = castExpr.expr;
                    arg.t = castExpr.t;
                    changed = true;
                }
            }

            if (changed) {
                context.submitNode(arg, true);
            }
        }

        if (ext.kind != ExNone || params.length == 0) {
            return;
        }

        switch params[params.length - 1].t {
            case TAbstract({ pack: ['haxe'], name: 'Rest' }, [element]) if (restStart != -1 || args.length < params.length):
                collapseRestArgs(expr, restStart == -1 ? args.length : restStart, element);
            case _:
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TCall({ expr: TIdent("__go__") }, _):
                // nothing

            case TCall({ t: TFun(params, ret), expr: callee }, args):
                norm(
                    FieldAccessExtern.getExternInfo(context, new HxbTypedExpr(callee, TFun(params, ret), expr.pos)),
                    args,
                    params,
                    expr,
                    declaredParams(callee)
                );

            // follow the typedef of function types, as they are no longer aliases, see TypeWriter writeTypedef func
            case TCall({ t: t = TType(_, _), expr: callee }, args) if (TypeHelper.follow(context, t).match(TFun(_, _))):
                switch TypeHelper.follow(context, t) {
                    case TFun(params, ret):
                        norm(
                            FieldAccessExtern.getExternInfo(context, new HxbTypedExpr(callee, TFun(params, ret), expr.pos)),
                            args,
                            params,
                            expr,
                            declaredParams(callee)
                        );
                    case _:
                }

            case TCall({ expr: TConst(TSuper), t: TInst(tp, _) }, args) | TNew(tp, _, args): {
                var m = context.resolve(tp);
                if (m == null) {
                    return;
                }

                var base = switch m {
                    case MClass(x): x;
                    case _: return;
                }

                if (base.constructor != null) {
                    switch base.constructor.type {
                        case TFun(params, ret): norm({ kind: base.flags & HxbClassFlag.CExtern != 0 ? ExModule : ExNone, field: base.constructor }, args, params, expr, null);
                        case _: return;
                    }
                }
            }

            case _: null;
        }
    }

    function declaredParams(callee: HxbTypedExprDef): Null<Array<HxbFunArg>> {
        return switch callee {
            case TLocal({ type: TFun(ps, _) }): ps;
            case TField(_, FEnum(tp, ef)): switch context.resolve(tp) {
                case MEnum(e):
                    var ctor = e.constructors.filter(c -> c.name == ef.name)[0];
                    switch ctor?.type {
                        case TFun(ps, _): ps;
                        case _: null;
                    }

                case _: null;
            }

            case _: null;
        }
    }

    static function isSpreadOfRest(arg: HxbTypedExpr): Bool {
        if (arg.t == null) {
            trace(arg);
        }

        return arg.t.match(TAbstract({ pack: ['haxe'], name: 'Rest' }, _))
            && arg.expr.match(TUnop(OpSpread, _, _));
    }

    static function needsCast(arg: HxbTypedExpr, toType: HxbType): Bool {
        return (!(toType.match(TDynamicAny | TDynamic(_)) && !(arg.expr.match(TConst(TInt(_))) && arg.t.match(TInt))) || arg.t.match(TAbstract({ pack: [], name: "Null" }, _)))
            && !TypeHelper.compare(arg.t, toType);
    }

    function rewriteSpreadArg(arg: HxbTypedExpr, elementType: HxbType): Void {
        var inner = switch arg.expr {
            case TUnop(OpSpread, _, e): e;
            case _: arg;
        };

        while (inner.expr.match(TCast(_, _))
            && (inner.t == null
                || inner.t.match(TDynamic(_) | TDynamicAny)
                || inner.t.match(TAbstract({ pack: ['haxe'], name: 'Rest' }, _))
                || inner.t.match(TInst({ name: "Array", pack: [] }, [TDynamic(_) | TDynamicAny])))
            ) {
            inner = switch inner.expr {
                case TCast(e, _): e;
                case _: inner;
            };
        }

        var isDynamic = inner.t == null || inner.t.match(TDynamic(_) | TDynamicAny);
        var slice = isDynamic
            ? ExprHelper.createCallStatic(context, { pack: ['go', 'haxe'], name: 'HxDynamic', moduleName: 'HxDynamic' }, 'toAnySlice', [hx2go.normaliser.ExprCopy.copy(inner)])
            : ExprHelper.createUntyped("{0}.Underlying()", [hx2go.normaliser.ExprCopy.copy(inner)]);

        arg.expr = ExprHelper.createUntyped("{0}...", [slice]).expr;
        arg.t = elementType;
    }

    function collapseRestArgs(expr: HxbTypedExpr, restStart: Int, elementType: HxbType): Void {
        expr.expr = switch expr.expr {
            case TCall(callee, args):
                var placeholders = [for (i in 0...args.length - restStart) '{$i}'].join(", ");
                var slice = ExprHelper.createUntyped('HxMakeArray[any]($placeholders)', args.slice(restStart).map(a -> ExprHelper.createCast(ExprCopy.copy(a), elementType)));
                slice.t = elementType;
                context.submitNode(slice, true);

                TCall(callee, args.slice(0, restStart).concat([slice]));

            case TNew(tp, params, args):
                var placeholders = [for (i in 0...args.length - restStart) '{$i}'].join(", ");
                var slice = ExprHelper.createUntyped('HxMakeArray[any]($placeholders)', args.slice(restStart).map(a -> ExprHelper.createCast(ExprCopy.copy(a), elementType)));
                slice.t = elementType;
                context.submitNode(slice, true);

                TNew(tp, params, args.slice(0, restStart).concat([slice]));

            case _:
                return;
        }
    }

}
