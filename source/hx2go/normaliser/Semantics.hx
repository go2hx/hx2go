package hx2go.normaliser;

import hx2go.util.TypeHelper;
import hxb.Typed.HxbTypedExpr;
import hxb.tools.TypedExprTools;
import hxb.Ast.HxbBinop;
import hxb.Typed.HxbTypedExprDef;
import hxb.HxbType;

class Semantics {

    public static function getExprKind(e: HxbTypedExpr): ExprKind {
        return switch e.expr {
            case TSwitch(_) |
                 TBlock(_) |
                 TVar(_) |
                 TWhile(_) |
                 TIf(_) |
                 TReturn(_) |
                 TBinop(OpAssignOp(_), _, _) |
                 TBinop(OpAssign, _, _) |
                 TUnop(OpIncrement, _, _) |
                 TUnop(OpDecrement, _, _) |
                 TThrow(_) |
                 TTry(_) |
                 TBreak |
                 TContinue: KStmt;

            case TFunction(_) |
                 TObjectDecl(_) |
                 TArrayDecl(_) |
                 TArray(_) |
                 TConst(_) |
                 TField(_) |
                 TCast(_) |
                 TBinop(_) |
                 TUnop(_) |
                 TNew(_) |
                 TParenthesis(_) |
                 TEnumIndex(_) |
                 TEnumParameter(_) |
                 TIdent(_) |
                 TLocal(_) |
                 TTypeExpr(_): KExpr;

            case TMeta(_, e):
                getExprKind(e);
            case TCall({ expr: TIdent("__go__") }, params) if (isGoExpressionSnippet(params)):
                KExpr;

            case TCall(_):
                KEither;
        }
    }

    static var snippetCache: Map<String, Bool> = new Map();

    static function isGoExpressionSnippet(params: Array<HxbTypedExpr>): Bool {
        var template = switch (params[0] != null ? params[0].expr : null) {
            case TConst(TString(s)): s;
            case _: return false;
        }

        var cached = snippetCache.get(template);
        if (cached != null) {
            return cached;
        }

        var result = isExpressionTemplate(template);
        snippetCache.set(template, result);
        return result;
    }

    static function isExpressionTemplate(template: String): Bool {
        var t = StringTools.trim(template);
        if (t.indexOf(" = ") != -1 || t.indexOf(":=") != -1 || t.indexOf("<-") != -1) {
            return false;
        }

        if (~/([-+*\/%&|^]|<<|>>)=/.match(t)) {
            return false;
        }

        for (builtin in ["delete(", "clear(", "panic(", "close("]) {
            if (StringTools.startsWith(t, builtin)) {
                return false;
            }
        }

        if (~/^\{[0-9]+\}[^\n]*[^\n)+-]$/.match(t)) {
            return true;
        }

        if (t.length == 0 || t.charAt(0) == "}" || t.charAt(0) == "{") {
            return false;
        }

        for (kw in ["for ", "return", "go ", "defer ", "select", "switch ", "if ", "case ", "default:"]) {
            if (StringTools.startsWith(t, kw)) {
                return false;
            }
        }

        return true;
    }

    public static function canHold(p: HxbTypedExpr, expr: HxbTypedExpr): Bool {
        return switch getExprKind(expr) {
            case KStmt: canHoldStmt(p);
            case KExpr: canHoldExpr(p);
            case KEither: true;
        }
    }

    public static function canHoldStmt(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TBlock(_) |
                 TIf(_) |
                 TSwitch(_) |
                 TFunction(_) |
                 TTry(_) |
                 TWhile(_): true;

            case _: false;
        }
    }

    public static function canHoldExpr(expr: HxbTypedExpr): Bool {
        return switch expr.expr {
            case TBlock(_): false;
            case _: true;
        }
    }

    static var mutateCache: haxe.ds.ObjectMap<HxbTypedExpr, Bool> = new haxe.ds.ObjectMap();

    public static function clearMutateCache(): Void {
        mutateCache = new haxe.ds.ObjectMap();
    }

    static function internalMutates(e: HxbTypedExpr): Bool {
        if (e == null || e.expr == null) return false;

        var cached = mutateCache.get(e);
        if (cached != null) return cached;

        var res = false;
        TypedExprTools.iter(e, c -> {
            if (res) return; // short-circuit: stop walking once a mutation is found
            if (c == null || c.expr == null) return;
            if (!canHold(e, c) || internalMutates(c)) res = true;
        });

        mutateCache.set(e, res);
        return res;
    }

    public static function goingToMutate(e: HxbTypedExpr, parent: HxbTypedExpr): Bool {
        return !canHold(parent, e) || internalMutates(e);
    }

    public static function isConstant(e: HxbTypedExpr): Bool {
        return switch e.expr {
            case TConst(TThis | TSuper): false;
            case TConst(_): true;
            case TParenthesis(e1) | TMeta(_, e1) | TCast(e1, _): isConstant(e1);
            case TUnop(OpNeg | OpNegBits, _, e1): isConstant(e1);
            case _: false;
        }
    }

    // TODO: check purity status for TCall
    public static function hasSideEffects(e: HxbTypedExpr): Bool {
        return switch e.expr {
            case TConst(_) | TLocal(_) | TTypeExpr(_) | TIdent(_): false;
            case TParenthesis(e1) | TMeta(_, e1) | TCast(e1, _) | TEnumIndex(e1) | TEnumParameter(e1, _, _): hasSideEffects(e1);
            case TBinop(OpAssign | OpAssignOp(_), _, _): true;
            case TBinop(_, a, b): hasSideEffects(a) || hasSideEffects(b);
            case TUnop(OpIncrement | OpDecrement, _, _): true;
            case TUnop(_, _, e1): hasSideEffects(e1);
            case TField(e1, _): hasSideEffects(e1); // TODO: check; getters/setters
            case TArray(a, b): hasSideEffects(a) || hasSideEffects(b); // TODO: check; arrayAccess meta
            case TObjectDecl(fields): Lambda.exists(fields, f -> hasSideEffects(f.expr));
            case TArrayDecl(values): Lambda.exists(values, hasSideEffects);
            case _: true; // conservative assumption
        };
    }

    public static function ensure(parent: HxbTypedExpr, children: Array<HxbTypedExpr>, preprocessor: Normaliser, scope: Scope, ancestor: Null<Ancestor>): Void {
        var mutate = new Array<Bool>();
        var impure = new Array<Bool>();
        var willMutate = false;
        for (child in children) {
            if (child.expr == null) {
                mutate.push(false);
                impure.push(false);
                continue;
            }

            var m = goingToMutate(child, parent);
            var i = hasSideEffects(child) || m;
            mutate.push(m);
            impure.push(i);
            willMutate = willMutate || i;
        }

        if (!willMutate) {
            return preprocessor.iterateExpr(parent, scope, ancestor);
        }

        switch parent.expr {
            case TBinop(OpBoolAnd, left, right): // x && y -> if (x) y else false
                parent.t = TBool;
                parent.expr = TIf(
                    left,
                    right,
                    new HxbTypedExpr(TConst(
                        TBool(false)
                    ), TBool, null)
                );

                preprocessor.processExpr(parent, scope, ancestor);

            case TBinop(OpBoolOr, left, right): // x || y -> if (x) true else y
                parent.t = TBool;
                parent.expr = TIf(
                    left,
                    new HxbTypedExpr(TConst(
                        TBool(true)
                    ), TBool, null),
                    right
                );

                preprocessor.processExpr(parent, scope, ancestor);

            case _: // f(x, y) -> z = x; w = y; f(z, w);
                var ca: Ancestor = { up: ancestor, node: parent, scope: scope };
                var lastImpure = -1;
                for (i in 0...children.length) {
                    if (children[i].expr != null && impure[i]) {
                        lastImpure = i;
                    }
                }

                switch parent.expr {
                    case TCall(callee, _) if (callee != null && callee.expr != null):
                        preprocessor.processExpr(callee, scope, ca);
                        if (lastImpure != -1 && isReassignableCallee(callee, preprocessor.context)) {
                            callee.expr = scope.temp(parent, ExprCopy.copy(callee), preprocessor, scope, ca).expr;
                        }

                    case _:
                }

                for (i in 0...children.length) {
                    var child = children[i];
                    if (child.expr == null) {
                        continue;
                    }

                    if (mutate[i]) preprocessor.processExpr(child, scope, ca);
                    else if (i < lastImpure && !isConstant(child)) child.expr = scope.temp(parent, ExprCopy.copy(child), preprocessor, scope, ca).expr;
                    else preprocessor.processExpr(child, scope, ca);
                }
        }
    }

    static function isReassignableCallee(callee: HxbTypedExpr, context: IContext): Bool {
        return switch callee.expr {
            case TField(_, FStatic(tp, cf)) if (cf.name != null):
                switch context.resolve(tp) {
                    case MClass(c):
                        var f = c.statics.filter(f -> f.name == cf.name)[0];
                        f != null && f.kind.match(KMethod(MethDynamic) | KVar(_, _));

                    case _: false;
                }

            case TField(_, FInstance(_, _, cf)) if (cf.name != null): StringTools.endsWith(cf.name, "_Dyn");
            case TParenthesis(e) | TMeta(_, e): isReassignableCallee(e, context);
            case _: false;
        }
    }

    public static function getIntegerSigned(t: HxbType): Bool {
        return switch t {
            case TAbstract({ pack: [], name: "Int" | "Dynamic" }, _) | TAbstract({ pack: ["go"], name: "GoInt" | "Int8" | "Int16" | "Int32" | "Int64" }, _) | TInt | TDynamicAny | TDynamic(_): true;
            case TAbstract({ pack: [], name: "UInt" }, _) | TAbstract({ pack: ["go"], name: "GoUInt" | "UInt8" | "UInt16" | "UInt32" | "UInt64" | "Rune" | "Byte"  }, _): false;
            case TAbstract({ pack: ["haxe"], name:  "Int64"  }, _): true;
            case TAbstract({ pack: ["haxe"], name:  "UInt64" }, _): false;
            case _: true; // abstract should not cause this code path anyway.
        }
    }

    public static function getIntegerWidth(t: HxbType): Int {
        return switch t {
            case TAbstract({ pack: ["go"], name: "Int" | "UInt" | "GoInt" | "GoUInt" }, _) | TInt | TDynamicAny | TDynamic(_): 64; // for GoInt I assume the wider type, i could add special handling but that is extra complexity for little (to no) gain.
            case TAbstract({ pack: ["go"], name: "Int8" | "UInt8" | "Rune" | "Byte" }, _): 8;
            case TAbstract({ pack: ["go"], name: "Int16" | "UInt16" }, _): 16;
            case TAbstract({ pack: [], name: "Int" | "Dynamic" | "UInt" }, _) | TAbstract({ pack: ["go"], name: "Int32" | "UInt32" }, _): 32;
            case TAbstract({ pack: ["go"], name: "Int64" | "UInt64" }, _): 64;
            case TAbstract({ pack: ["haxe"], name:  "Int64" | "UInt64" }, _): 64;
            case _: 64; // abstract should not cause this code path anyway.
        }
    }

    public static function canBypassNull(context: IContext, n: HxbType): Bool {
        var t = context.normalize(TypeHelper.follow(context, n));
        return !isBoolType(context, t) && !isIntegerType(context, t) && !isFloatType(context, t) && !isStringType(context, t);
    }

    public static function isFloatType(context:IContext, t: HxbType): Bool {
        return switch TypeHelper.follow(context, t) {
            case TAbstract({ pack: [], name: "Float" | "Single" }, _) | TAbstract({ pack: ["go"], name: "Float32" | "Float64" }, _) | TFloat: true;
            case _: false;
        }
    }

    public static function isBoolType(context:IContext, t: HxbType): Bool {
        return switch TypeHelper.follow(context, t) {
            case TAbstract({ pack: [], name: "Bool" }, _) | TBool: true;
            case _: false;
        }
    }
    
    public static function isInt64Type(context:IContext, t: HxbType): Bool {
        return switch TypeHelper.follow(context, t) {
            case TAbstract({ pack: ["go"], name: "Int64" | "UInt64" }, _): true;
            case TAbstract({ pack: ["haxe"], name:  "Int64" | "UInt64" }, _): true;
            case _: false;
        }
    }

    public static function isIntegerType(context:IContext, t: HxbType): Bool {
        return switch TypeHelper.follow(context, t) {
            case TAbstract({ pack: [], name: "Int" | "UInt" }, _) | TAbstract({ pack: ["go"], name: "GoInt" | "GoUInt" | "Int8" | "UInt8" | "Int16" | "UInt16" | "Int32" | "UInt32" | "Int64" | "UInt64" | "Rune" |  "Byte" }, _) | TInt: true;
            case TAbstract({ pack: ["haxe"], name: "Int32" | "Int64" | "UInt32" | "UInt64" }, _): true;
            case _: false;
        }
    }
    
    public static function isStringType(context:IContext, t: HxbType): Bool {
        return switch TypeHelper.follow(context, t) {
            case TAbstract({ pack: [], name: "String" }, _) | TString: true;
            case _: false;
        }
    }

    public static function isNullableType(context:IContext, t: HxbType): Bool {
        return switch TypeHelper.follow(context, t, false) {
            case TAbstract({ pack: [], name: "Null" }, _): true;
            case _: false;
        }
    }

    public static function getNullableType(context:IContext, t: HxbType): HxbType {
        return switch TypeHelper.follow(context, t, false) {
            case TAbstract({ pack: [], name: "Null" }, p): p[0];
            case _: null;
        }
    }

    public static function isNullableExpr(context:IContext, e:HxbTypedExpr):Bool {
        if (e == null) {
            return false;
        }

        return switch e.expr {
            case TLocal(v) if (v != null && v.type != null):
                isNullableType(context, context.normalize(v.type));
            case TParenthesis(inner) | TMeta(_, inner):
                isNullableExpr(context, inner);
            case _:
                e.t != null && isNullableType(context, e.t);
        }
    }

    static function isPanicCall(e: HxbTypedExpr): Bool {
        return switch e.expr {
            case TCall({ expr: TCall({ expr: TIdent("__go__") }, args) }, _)
                if (args.length > 0 && args[0].expr.match(TConst(TString("panic")))): true;
            case _: false;
        }
    }

    static function breaksLoop(e: HxbTypedExpr): Bool {
        return switch e.expr {
            case TBreak: true;
            case TWhile(_, _, _) | TFunction(_): false;
            case _:
                var found = false;
                TypedExprTools.iter(e, c -> found = found || (c != null && breaksLoop(c)));
                found;
        }
    }

    static function isTrueConstant(e: HxbTypedExpr): Bool {
        return switch e.expr {
            case TConst(TBool(true)): true;
            case TParenthesis(inner) | TMeta(_, inner): isTrueConstant(inner);
            case _: false;
        }
    }

    public static function allPathsReturn(e: HxbTypedExpr): { allPathsReturn: Bool, isVoidType: Bool } {
        return switch e.expr {
            case TReturn(e1):
                { allPathsReturn: true, isVoidType: e1 == null || (e1.t != null && e1.t.match(TVoid)) };

            case TThrow(_):
                { allPathsReturn: true, isVoidType: true };

            case TCall(_) if (isPanicCall(e)):
                { allPathsReturn: true, isVoidType: true };

            case TBlock(exprs):
                exprs.length > 0 ? allPathsReturn(exprs[exprs.length - 1]) : { allPathsReturn: false, isVoidType: false };

            case TIf(_, eif, eelse):
                if (eelse == null) { allPathsReturn: false, isVoidType: false }
                else {
                    var rif = allPathsReturn(eif);
                    var relse = allPathsReturn(eelse);
                    { allPathsReturn: rif.allPathsReturn && relse.allPathsReturn, isVoidType: rif.isVoidType && relse.isVoidType };
                }

            case TSwitch(_, cases, edef):
                var ok = cases.length > 0 && edef != null;
                var isVoid = true;
                for (c in cases) {
                    var r = allPathsReturn(c.expr);
                    ok = ok && r.allPathsReturn;
                    isVoid = isVoid && r.isVoidType;
                }
                if (edef != null) {
                    var r = allPathsReturn(edef);
                    ok = ok && r.allPathsReturn;
                    isVoid = isVoid && r.isVoidType;
                }
                { allPathsReturn: ok, isVoidType: isVoid };

            case TTry(e1, catches):
                var r1 = allPathsReturn(e1);
                if (!r1.allPathsReturn) { allPathsReturn: false, isVoidType: false }
                else {
                    var ok = true;
                    var isVoid = r1.isVoidType;
                    for (c in catches) {
                        var r = allPathsReturn(c.expr);
                        ok = ok && r.allPathsReturn;
                        isVoid = isVoid && r.isVoidType;
                    }
                    { allPathsReturn: ok, isVoidType: isVoid };
                }

            case TWhile(econd, e1, true) if (isTrueConstant(econd)):
                { allPathsReturn: !breaksLoop(e1), isVoidType: allPathsReturn(e1).isVoidType };

            case TParenthesis(e1) | TMeta(_, e1):
                allPathsReturn(e1);

            case _:
                { allPathsReturn: false, isVoidType: false };
        }
    }
    
}
