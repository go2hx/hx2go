package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.HxbType;
import hxb.TypePath;
import hx2go.util.ExprHelper;
import hx2go.util.TypeHelper;

class CastSafe  extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TCast(e, m) if (m != null && e.t != null && expr.t != null): basicName(TypeHelper.follow(context, expr.t)) != null;
            case _: false;
        }
    }

    static function basicName(t: HxbType): Null<String> {
        return switch t {
            case TInt | TAbstract({ name: "Int", pack: [] }, _): "Int";
            case TFloat | TAbstract({ name: "Float", pack: [] }, _): "Float";
            case TBool | TAbstract({ name: "Bool", pack: [] }, _): "Bool";
            case TString | TInst({ name: "String", pack: [] }, _): "String";
            case _: null;
        }
    }

    static function isDynamicSource(t: HxbType): Bool {
        return switch t {
            case TDynamic(_) | TDynamicAny | TMono(_) | TTypeParam(_) | TUnboundTypeParam(_) | TAbstract({ name: "Any", pack: [] }, _): true;
            case _: false;
        }
    }

    static function isObjectSource(t: HxbType): Bool {
        return switch t {
            case TInst(_, _) | TEnum(_, _) | TAnon(_) | TFun(_, _): true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TCast(e, m) if (m != null): {
                var target = basicName(TypeHelper.follow(context, expr.t));
                if (target == null) {
                    return;
                }

                var sourceType = TypeHelper.follow(context, e.t);
                var source = basicName(sourceType);

                if (source == target || (source == "Int" && target == "Float") || (source == null && !isDynamicSource(sourceType) && !isObjectSource(sourceType))) {
                    expr.expr = TCast(e, null);
                    context.submitNode(expr, true, 1);
                    return;
                }

                var targetExpr = new HxbTypedExpr(TConst(TString(target)), TString, expr.pos);
                var check = ExprHelper.createCallStatic(context, { name: "HxDynamic", moduleName: "HxDynamic", pack: ["go", "haxe"] }, "safeCast", [ e, targetExpr ]);
                check.t = TDynamicAny;

                var queued = e.t.match(TDynamic(_) | TDynamicAny);
                expr.expr = TCast(check, null);

                if (!queued) {
                    context.submitNode(expr, false, 1);
                }
            }

            case _: null;
        }
    }

}