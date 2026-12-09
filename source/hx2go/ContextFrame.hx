package hx2go;

import hxb.Typed.HxbTypedExpr;
import hxb.HxbModuleType;
import hxb.HxbClassField;

class ContextFrame {

    public var passes: Array<ICompilerPass>;
    public var pending: Array<Null<Array<HxbTypedExpr>>>;
    public var currentPassIndex: Int;
    public var type: HxbModuleType;
    public var moduleKey: String;
    public var field: HxbClassField;

    public function new(passes: Array<ICompilerPass>, type: HxbModuleType, moduleKey: String, ?field: HxbClassField) {
        this.passes = passes;
        this.type = type;
        this.moduleKey = moduleKey;
        this.pending = [];
        this.currentPassIndex = -1;
        this.field = field;
    }

    public function enqueue(passIndex: Int, node: HxbTypedExpr): Void {
        var queue = pending[passIndex];
        if (queue == null) {
            queue = [];
            pending[passIndex] = queue;
        }

        queue.push(node);
    }

}
