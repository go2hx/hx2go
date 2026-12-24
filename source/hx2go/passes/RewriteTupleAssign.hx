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
import hxb.flags.HxbClassFieldFlag;
import hxb.Typed.HxbVar;
import hx2go.util.TypeHelper;

class RewriteTupleAssign extends CompilerPass {

    private static var tupleId: Int = 0;

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TCall(e, _) if (e.t != null && TypeHelper.follow(context, e.t).match(
                TFun(_, TType({ name: 'Tuple', pack: ['go'] }, _))
            )): true;
            case _: false;
        }
    }

    public function getTupleInfo(expr: HxbTypedExpr) {
        return switch expr.expr {
            case TField(left, FStatic(tp, ref) | FInstance(tp, _, ref) | FClosureInstance(tp, _, ref)): {
                var mt = context.resolve(tp);
                if (mt == null) {
                    return null;
                }

                return switch mt {
                    case MClass(cls): {
                        var info = cls.statics.concat(cls.fields).filter(x -> x.name == ref.name)[0];
                        if ((info.flags & HxbClassFieldFlag.CfExtern) == 0 && (cls.flags & HxbClassFlag.CExtern) == 0) {
                            return null;
                        }

                        for (fm in info.meta) {
                            switch fm.name {
                                case ":go.Tuple":
                                    return fm.params.map(p -> switch p.expr {
                                        case EConst(CString(x, _)): x;
                                        case _: null;
                                    });

                                case _: null;
                            }
                        }

                        null;
                    }

                    case _: null;
                }
            }
            case TField({ t: TType(tp, _) }, FAnon(ref)): {
                return switch context.resolve(tp) {
                    case MTypedef({ type: TAnon(anon) }): {
                        var info = anon.fields.filter(x -> x.name == ref.name)[0];
                        var meta = info?.meta.filter(m -> m.name == ":go.Tuple")[0];

                        meta?.params.map(p -> switch p.expr {
                            case EConst(CString(x, _)): x;
                            case _: null;
                        });
                    }

                    case _: null;
                }
            }
            case _: null;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TCall(e, params): {
                var info = getTupleInfo(e);
                if (info == null) {
                    return;
                }

                var local = hx2go.normaliser.ExprCopy.copy(expr);
                var id = 'hx_tuple_${tupleId++}';
                var tmp = new HxbVar(
                    -1,
                    id,
                    VUser(TVOLocalVariable),
                    0,
                    [],
                    expr.pos,
                    expr.t
                );

                expr.expr = TBlock([
                    new HxbTypedExpr(TVar(tmp, null), TVoid, expr.pos),
                    ExprHelper.createUntyped('${info.map(v -> '${id}.${StringConversions.toPascalCase(v)}').join(', ')} = {0}', [local]),
                    new HxbTypedExpr(TLocal(tmp), expr.t, expr.pos)
                ]);

                context.submitNode(expr, true, 1);
            }

            case _: null;
        }
    }

}