package hx2go.passes;

import hxb.Typed.HxbTypedExpr;
import hxb.Typed.HxbFieldAccess;
import hx2go.util.ExprHelper;
import hxb.flags.HxbClassFieldFlag;
import hxb.flags.HxbClassFlag;
import hx2go.util.StringConversions;

class FieldAccessInstance extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TField(_, FInstance(_) | FClosureInstance(_)): true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TField(e, FInstance(tp, params, cf) | FClosureInstance(tp, params, cf)): {
                var mt = context.resolve(tp);
                if (mt == null) {
                    return;
                }

                var cls = switch mt {
                    case MClass(x): x;
                    case _: return;
                }

                if (cls.flags & HxbClassFlag.CExtern != 0) {
                    return;
                }

                if (cf.name == "_RTTI") { // special case for RTTI
                    if (!context.omitVTable(cls)) {
                        e.expr = TField(hx2go.normaliser.ExprCopy.copy(e), FInstance(tp, params, {
                            name: 'VTable',
                            owner: cf.owner,
                            kind: cf.kind,
                            depth: cf.depth
                        }));

                        context.submitNode(e, true);
                    }

                    expr.expr = TField(e, FInstance(tp, params, {
                        name: StringConversions.nameToFieldName(cf.name),
                        owner: cf.owner,
                        kind: cf.kind,
                        depth: cf.depth
                    }));

                    return;
                }

                var field = cls.fields.filter(f -> f.name == cf.name)[0];
                if (field == null) {
                    return;
                }

                if (field.flags & HxbClassFieldFlag.CfExtern != 0) {
                    return;
                }

                var isInterface = cls.flags & HxbClassFlag.CInterface != 0;

                switch field.kind {
                    case KMethod(MethDynamic) if (isInterface && !context.omitVTable(cls)): {
                        e.expr = TField(hx2go.normaliser.ExprCopy.copy(e), FInstance(tp, params, {
                            name: 'VTable',
                            owner: cf.owner,
                            kind: cf.kind,
                            depth: cf.depth
                        }));

                        context.submitNode(e, true);
                    }

                    case KMethod(MethDynamic): {
                        expr.expr = TField(e, FInstance(tp, params, {
                            name: StringConversions.nameToFieldName(cf.name) + "_Dyn",
                            owner: cf.owner,
                            kind: cf.kind,
                            depth: cf.depth
                        }));

                        return;
                    }

                    case KMethod(_) if (!context.omitVTable(cls)): {
                        e.expr = TField(hx2go.normaliser.ExprCopy.copy(e), FInstance(tp, params, {
                            name: 'VTable',
                            owner: cf.owner,
                            kind: cf.kind,
                            depth: cf.depth
                        }));

                        context.submitNode(e, true);
                    }

                    case _: null;
                }

                expr.expr = TField(e, FInstance(tp, params, {
                    name: StringConversions.nameToFieldName(cf.name),
                    owner: cf.owner,
                    kind: cf.kind,
                    depth: cf.depth
                }));
            }

            case _: null;
        }
    }

}