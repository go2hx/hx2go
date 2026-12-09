package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.Typed.HxbFieldAccess;
import hxb.HxbModuleType;
import hxb.Typed.HxbTypedExprDef;
import hxb.HxbType;
import hxb.flags.HxbClassFieldFlag;
import hxb.flags.HxbClassFlag;
import hx2go.util.TypeHelper;
import hxb.HxbClassField;

class FieldAccessGeneric extends CompilerPass {

    static function isDynamic(t:HxbType):Bool {
        return switch (t) {
            case TDynamicAny | TDynamic(_): true;
            case TFun(args, ret): false;
            case TInst(_, params) | TEnum(_, params) | TType(_, params) | TAbstract(_, params): false;
            case _: false;
        }
    }

     static function containsDynamic(t:HxbType):Bool {
        return switch (t) {
            case TDynamicAny | TDynamic(_): true;
            case TFun(args, ret):
                if (containsDynamic(ret)) return true;
                for (a in args) {
                    if (containsDynamic(a.t)) return true;
                }
                false;
            case TInst(_, params) | TEnum(_, params) | TType(_, params) | TAbstract(_, params):
                for (p in params) {
                    if (containsDynamic(p)) return true;
                }
                false;
            case _: false;
        }
    }

    static function findField(cls: HxbClass, name: String): Null<HxbClassField> {
        for (f in cls.fields) {
            if (f.name == name) return f;
        }

        for (f in cls.statics) {
            if (f.name == name) return f;
        }

        return null;
    }

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TField(_): true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TField(left, FStatic(tp, ref) | FInstance(tp, _, ref) | FClosureInstance(tp, _, ref)): {
                var mt = context.resolve(tp);
                if (mt == null) {
                    return;
                }

                switch mt {
                    case MClass(cls): {
                        var field = findField(cls, ref.name); // cant use same name for static and instance, so this is ok
                        if (field == null) {
                            return;
                        }

                        if (field.flags & HxbClassFieldFlag.CfExtern != 0 || cls.flags & HxbClassFlag.CExtern != 0) {
                            return;
                        }

                        var erased = TypeHelper.goEraseType(field.type);

                        if (containsDynamic(erased) && !containsDynamic(expr.t) && TypeHelper.compare(TypeHelper.goEraseType(expr.t), expr.t)) {
                            expr.expr = TCast(new HxbTypedExpr(expr.expr, erased, expr.pos), null);
                            context.submitNode(expr, true, 1);
                            return;
                        }

                        if (isDynamic(erased) && !isDynamic(expr.t) && TypeHelper.compare(TypeHelper.goEraseType(expr.t), expr.t)) {
                            expr.expr = TCast(new HxbTypedExpr(expr.expr, erased, expr.pos), null);
                            context.submitNode(expr, true, 1);
                            return;
                        }

                        

                        expr.t = erased;
                    }

                    case _: null;
                }
            }

            case _: null;
        }
    }

}