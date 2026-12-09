package hx2go.normaliser;

import hxb.Typed.HxbTypedExpr;
import hxb.Typed.HxbTypedExprDef;
import hxb.Typed.HxbVar;
import hxb.Typed.HxbVarKind;
import hxb.Typed.HxbVarOrigin;
import hxb.HxbType;

#if go
import go.Map;
#end

private class LocalName {
    public final alias: Null<String>;
    public final iteration: Int;

    public function new(alias: Null<String>, iteration: Int) {
        this.alias = alias;
        this.iteration = iteration;
    }
}

@:structInit
class Scope {

    public var lastValidBlock: HxbTypedExpr = null;
    public var activeLoop: HxbTypedExpr = null;
    public var activeSwitch: HxbTypedExpr = null;
    public var activeFunction: HxbTypedExpr = null;
    public var activeSwitchAllPathsReturn: Bool = false;
    public var activeTry: HxbTypedExpr = null;
    public var activeTryOwnsBreak: Bool = false;
    public var activeLoopLabel: Null<String> = null;
    // pass by ref across scope copies
    public var tmpId: Array<Int> = [0];
    var baseNames: Map<String, LocalName> = new Map();
    var baseCount: Int = 0;
    var localNames: Map<String, LocalName> = new Map();
    var localCount: Int = 0;

    function lookupName(name: String): Null<LocalName> {
        var local = localNames.get(name);
        return local != null ? local : baseNames.get(name);
    }

    function setName(name: String, entry: LocalName): Void {
        if (!localNames.exists(name)) localCount++;
        localNames.set(name, entry);

        if (localCount > 16 + (baseCount >> 2)) {
            var merged = baseNames.copy();
            for (key in localNames.keys()) {
                if (!baseNames.exists(key)) baseCount++;
                merged.set(key, localNames.get(key));
            }

            baseNames = merged;
            localNames = new Map();
            localCount = 0;
        }
    }

    function aliasOf(name: String): String {
        var entry = lookupName(name);
        return entry != null && entry.alias != null ? entry.alias : name;
    }

    public function reserveName(name: String): Void {
        var entry = lookupName(name);
        setName(name, new LocalName(entry?.alias, 0));
    }

    public function removeAlias(name: String): Void {
        var entry = lookupName(name);
        if (entry == null || entry.alias == null) return;
        setName(name, new LocalName(null, entry.iteration));
    }

    public function temp(before: HxbTypedExpr, expr: HxbTypedExpr, preprocessor: Normaliser, scope: Scope, ancestor: Ancestor, ?explicitType: HxbType): HxbTypedExpr {
        var varInfo: HxbVar = {
            id: -1,
            kind: VUser(TVOLocalVariable),
            flags: 0,
            meta: [],
            pos: null,
            name: '_hx_tmp_${tmpId[0]++}',
            type: explicitType ?? expr.t
        };

        scope.insert(
            before,
            new HxbTypedExpr(TVar(varInfo, ExprCopy.copy(expr)), null, null),
            preprocessor,
            scope,
            ancestor
        );

        return new HxbTypedExpr(TLocal(varInfo), explicitType ?? expr.t, expr?.pos);
    }

    public function insert(before: HxbTypedExpr, expr: HxbTypedExpr, preprocessor: Normaliser, scope: Scope, ancestor: Ancestor): Void {
        var stmt = ancestor;
        var parent = ancestor;

        while (parent != null && parent.node != lastValidBlock) {
            stmt = parent;
            parent = parent.up;
        }

        if (parent == null) {
            return;
        }

        var into = switch parent.node.expr {
            case TBlock(x): x;
            case _: null;
        }

        if (into == null) {
            return;
        }

        var anchor = stmt != parent ? stmt.node : before;
        var at = into.indexOf(anchor);

        into.insert(at < 0 ? into.length : at, expr);

        preprocessor.processExpr(expr, parent.scope, parent);
    }

    public function hoist(exprs: Array<HxbTypedExpr>, preprocessor: Normaliser, scope: Scope, ancestor: Ancestor): HxbTypedExpr {
        var last = exprs.pop();

        for (e in exprs) {
            insert(last, e, preprocessor, scope, ancestor);
        }

        preprocessor.processExpr(last, scope, ancestor);

        return last;
    }

    public function getLocal(v: HxbVar): HxbTypedExprDef {
        return TLocal({
            name: aliasOf(v.name),
            id: v.id,
            kind: v.kind,
            flags: v.flags,
            meta: v.meta,
            pos: v.pos,
            type: v.type,
            extra: v.extra
        });
    }

    public function defineLocal(v: HxbVar, expr: HxbTypedExpr): HxbTypedExprDef {
        var entry = lookupName(v.name);
        var iter = entry != null ? entry.iteration + 1 : 0;
        var name = iter == 0 ? v.name : 'tmp_${v.name}_${iter}';

        setName(v.name, new LocalName(name, iter));

        return TVar({
            name: name,
            id: v.id,
            type: v.type,
            kind: v.kind,
            flags: v.flags,
            meta: v.meta,
            pos: v.pos,
            extra: v.extra
        }, expr);
    }

    public function copy(): Scope {
        return {
            lastValidBlock: lastValidBlock,
            baseNames: baseNames,
            baseCount: baseCount,
            localNames: localNames.copy(),
            localCount: localCount,
            activeLoop: activeLoop,
            activeSwitch: activeSwitch,
            activeFunction: activeFunction,
            activeSwitchAllPathsReturn: activeSwitchAllPathsReturn,
            activeTry: activeTry,
            activeTryOwnsBreak: activeTryOwnsBreak,
            activeLoopLabel: activeLoopLabel,
            tmpId: tmpId
        };
    }

}
