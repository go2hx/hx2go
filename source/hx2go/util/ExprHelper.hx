package hx2go.util;

import hxb.Typed.HxbTypedExpr;
import hxb.Typed.HxbTypedExprDef;
import hxb.HxbType;
import hxb.Typed.HxbModuleTypeRef;
import hxb.TypePath;
import hxb.Typed.HxbFieldAccess;

class ExprHelper {

    /**
        Removes expression wrappers without modifying the original AST.
        Casts are retained by default because they can change the value's type.
    **/
    public static function unwrap(e: HxbTypedExpr, mode: UnwrapMode = Syntax, ?accept: HxbTypedExpr -> Bool): HxbTypedExpr {
        while (e != null) {
            var inner = switch e.expr {
                case TParenthesis(inner): inner;
                case TMeta(_, inner) if (mode == Syntax || mode == All): inner;
                case TCast(inner, target) if (mode == All || mode == Casts || (mode == ImplicitCasts && target == null)): inner;
                case _: null;
            }
            if (inner == null || (accept != null && !accept(inner))) return e;
            e = inner;
        }
        return e;
    }

    public static function isNumericConst(e: HxbTypedExpr, unwrapCasts: Bool = false): Bool {
        e = unwrap(e, unwrapCasts ? All : Syntax);
        if (e == null) return false;
        return switch e.expr {
            case TConst(TInt(_) | TFloat(_)): true;
            case TUnop(_, _, inner): isNumericConst(inner, unwrapCasts);
            case _: false;
        }
    }

    public static function isResultType(t: HxbType): Bool {
        return t != null && switch t {
            case TAbstract({ pack: ['go'], name: 'Result' }, _): true;
            case TEnum({ pack: ['go'], name: 'ResultKind' }, _): true;
            case _: false;
        }
    }

    public static function unwrapResultType(e: HxbTypedExpr): HxbTypedExpr {
        return unwrap(e, ImplicitCasts, inner -> isResultType(inner.t));
    }

    public static function createNullNullable(context: IContext, t: HxbType): HxbTypedExpr {
        var nullableType = context.goType(t);
        return createUntyped('HxDefault[$nullableType]()', []);
    }

    public static function createUntyped(template: String, params: Array<HxbTypedExpr>): HxbTypedExpr {
        return new HxbTypedExpr(
            TCall(
                new HxbTypedExpr(TIdent("__go__"), TVoid, null),
                [
                    new HxbTypedExpr(TConst(TString(template)), TString, null)
                ].concat(params)
            ),
            null, null
        );
    }

    public static function createCast(expr: HxbTypedExpr, type: HxbType): HxbTypedExpr {
        return new HxbTypedExpr(
            TCast(hx2go.normaliser.ExprCopy.copy(expr), null),
            type,
            null
        );
    }

    public static function addExprToBlock(block:HxbTypedExpr, expr:HxbTypedExpr) {
        switch block.expr {
            case TBlock(el):
                el.unshift(expr);
            default:
                throw "not a block";
        }
    }

    public static function debug(e:HxbTypedExpr, find:String):Bool {
        var s = hxb.print.TypedExprPrinter.print(e);
        if (s.indexOf(find) != -1) {
            trace(s);
            trace(e.t);
            return true;
        }else{
            return false;
        }
    }

    public static function isBaseOf(context:IContext, key: String, start: TypePath): Bool {
        if (context.resolvedInstanceName(start) == key) {
            return true;
        }

        var cls = switch context.resolve(start) {
            case MClass(x): x;
            case _: return false;
        }

        if (cls.superClass != null && isBaseOf(context, key, cls.superClass.t)) {
            return true;
        }

        for (i in cls.interfaces) {
            if (isBaseOf(context, key, i.t)) {
                return true;
            }
        }

        return false;
    }

    public static function createCallStatic(context: IContext, type: TypePath, typeField: String, params: Array<HxbTypedExpr>): HxbTypedExpr {
        var mod = context.resolve(type);
        if (mod == null) {
            throw 'could not resolve static call on $type as module was not found';
        }

        var field = switch mod {
            case MClass(cls): Lambda.find(cls.statics, f -> f.name == typeField);
            case MAbstract(a): return createCallStatic(context, a.impl, typeField, params);
            case _:
                throw 'static call on unsupported module type $mod';
        }

        if (field == null) {
            throw 'field $typeField not found on $mod';
        }

        var fun = switch field.type {
            case TFun(params, ret): { params: params, ret: ret };
            case _: throw '$field on $mod is not a function';
        }

        return new HxbTypedExpr(
            TCall(new HxbTypedExpr(
                TField(
                    new HxbTypedExpr(
                        TTypeExpr(MTClass(type)),
                        null,
                        null
                    ),
                    FStatic(type, { owner: type, name: typeField, kind: FRStatic, depth: 0 })
                ),
                field.type,
                null
            ), params),
            fun.ret,
            null
        );
    }

}

enum abstract UnwrapMode(Int) {
    // All modes unwrap parentheses. Only these two unwrap metadata too.
    var Syntax;
    var All;
    var Casts;
    var ImplicitCasts;
}
