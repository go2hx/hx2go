package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.Typed.HxbFieldAccess;
import hx2go.util.ExprHelper;
import hxb.flags.HxbClassFieldFlag;
import hxb.flags.HxbClassFlag;
import hx2go.util.StringConversions;
import hx2go.util.TypeHelper;
import hx2go.normaliser.Semantics;
import hxb.HxbType;
import hx2go.normaliser.ExprCopy;
import hxb.TypeParamScope;

class FieldAccessArrayOrString extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TCall({ expr: TField(_, FInstance(_) | FClosureInstance(_)) }, _): true;
            case _: false;
        }
    }

    static function unifyFieldParams(expected: HxbType, actual: HxbType, out: Map<Int, HxbType>, scope: TypeParamScope = TPSField): Void {
        switch [expected, actual] {
            case [TTypeParam(s, i), _] if (s == scope):
                out.set(i, actual);

            case [TInst(_, pa), TInst(_, pb)] if (pa.length == pb.length):
                for (i in 0...pa.length) {
                    unifyFieldParams(pa[i], pb[i], out, scope);
                }

            case [TFun(argsA, retA), TFun(argsB, retB)] if (argsA.length == argsB.length):
                for (i in 0...argsA.length) {
                    unifyFieldParams(argsA[i].t, argsB[i].t, out, scope);
                }

                unifyFieldParams(retA, retB, out, scope);

            case _:
        }
    }

    public function isNullType(t: HxbType): Bool {
        return context.normalize(TypeHelper.followToDef(context, t)).match(TAbstract({ name: "Null", pack: [] }, _));
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TCall({ t: funType, expr: TField(e, FInstance(tp, params, cf) | FClosureInstance(tp, params, cf))}, args): {
                var mt = context.resolve(tp);
                if (mt == null) {
                    return;
                }

                var cls = switch mt {
                    case MClass(x): x;
                    case _: return;
                }

                if (tp.pack.length != 0 || (tp.name != 'Array' && tp.name != 'String')) {
                    return;
                }

                if (cls.flags & HxbClassFlag.CExtern == 0) {
                    return;
                }

                var field = cls.fields.filter(f -> f.name == cf.name)[0];
                if (field == null) {
                    return;
                }

                var needsNullCast = switch field.type {
                    case TFun(_, ret) if (TypeHelper.followToDef(context, ret).match(TAbstract({ name: "Null", pack: [] }, _)) && !expr.t.match(TAbstract({ name: "Null", pack: [] }, _))): true;
                    case _: false;
                }

                if (e.t.match(TDynamic(_) | TDynamicAny)) {
                    e = ExprHelper.createUntyped("HxAnyToArray({0})", [e]);
                    e.t = TInst({ name: "Array", moduleName: "Array", pack: [] }, [TDynamicAny]);
                }
                
                var isString = Semantics.isStringType(context, e.t);
                var className = if (isString) {
                    context.resolve({
                        name: 'HxString',
                        moduleName: 'HxString',
                        pack: ['go', 'haxe']
                    });
                    "Hx_Field_go_haxe_hxstring_";
                }else{
                    "Hx_Array_";
                }

                if (!isString && params.length == 1) {
                    var clsSubst = new Map<Int, HxbType>();
                    unifyFieldParams(field.type, funType, clsSubst, TPSType);

                    var declared = clsSubst.get(0);
                    var types = context.getWriter().types;
                    if (declared != null && types.writeHxbType(declared).toString() != types.writeHxbType(params[0]).toString()) {
                        params = [declared];
                    }
                }

                if (!needsNullCast && !isString && params.length == 1 && isNullType(params[0])) {
                    needsNullCast = switch field.type {
                        case TFun(_, ret): TypeHelper.followToDef(context, ret).match(TAbstract({ name: "Null", pack: [] }, _));
                        case _: false;
                    }
                }

                var name = '$className${isString ? cf.name : StringConversions.toPascalCase(cf.name)}';
                var staticArgs = [e].concat(args);
                var neededParams = params.map(p -> context.getWriter().types.writeHxbType(p));

                var recvElemGo = switch e.t {
                    case TInst({ name: "Array" }, [el]): context.getWriter().types.writeHxbType(el).toString();
                    case _: null;
                }
                var elemGo = !isString && params.length > 0 ? context.getWriter().types.writeHxbType(params[0]).toString() : null;

                if (recvElemGo != null && elemGo != null && recvElemGo != elemGo) {
                    var elemGo = context.getWriter().types.writeHxbType(params[0]).toString();
                    var viewed = ExprHelper.createUntyped('HxMakeArrayView[$elemGo]({0})', [ExprCopy.copy(staticArgs[0])]);
                    viewed.t = TInst({ name: "Array", moduleName: "Array", pack: [] }, [params[0]]);
                    staticArgs[0] = viewed;
                }

                if (field.params.length > 0) {
                    var subst = new Map<Int, HxbType>();
                    unifyFieldParams(field.type, funType, subst);

                    for (i in 0...field.params.length) {
                        var t = subst.get(i);
                        if (t != null) {
                            neededParams.push(context.getWriter().types.writeHxbType(t));
                        }
                    }
                }

                expr.expr = TParenthesis(ExprHelper.createUntyped('$name${neededParams.length > 0 ? '[${neededParams.join(", ")}]' : ''}(${[for (i in 0...staticArgs.length) i].map(v -> '{$v}').join(", ")})${needsNullCast ? '.Value' : ''}', staticArgs));
            }

            case _: null;
        }
    }

}