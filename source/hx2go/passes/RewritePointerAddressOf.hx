package hx2go.passes;

import hxb.Typed.HxbTypedExpr;

class RewritePointerAddressOf extends CompilerPass {

    public function match(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TCall({ expr: TField(_, FStatic({ moduleName: 'Pointer', pack: ['go'] | ['go', _] }, { name: 'addressOf' })) }, [_]): true;
            case _: false;
        }
    }

    public function execute(expr: HxbTypedExpr, frame: ContextFrame): Void {
        switch expr.expr {
            case TCall(_, [x]):
                expr.expr = TCast(x, null);
                context.submitNode(expr, true);

            case _: null;
        }
    }

}