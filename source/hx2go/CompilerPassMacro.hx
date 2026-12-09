package hx2go;

#if macro
import haxe.macro.Context;
import haxe.macro.Expr;
import haxe.macro.Type;

class CompilerPassMacro {

    public static function build(): Null<Array<Field>> {
        var fields = Context.getBuildFields();
        var match = Lambda.find(fields, f -> f.name == "match");
        if (match == null || Lambda.exists(fields, f -> f.name == "matchKinds")) {
            return null;
        }

        var kinds = matchKinds(match);
        var body = if (kinds == null) {
            macro return null;
        } else {
            var values = [for (k in kinds) macro $v{k}];
            macro return $a{values};
        }

        fields.push({
            name: "matchKinds",
            access: [APublic, AOverride],
            kind: FFun({ args: [], ret: macro : Null<Array<Int>>, expr: body }),
            pos: Context.currentPos()
        });

        return fields;
    }

    static function matchKinds(match: Field): Null<Array<Int>> {
        return switch match.kind {
            case FFun({ args: [arg], expr: body }) if (body != null): bodyKinds(body, arg.name);
            case _: null;
        }
    }

    static function bodyKinds(body: Expr, arg: String): Null<Array<Int>> {
        var statements = switch body.expr {
            case EBlock(exprs): exprs;
            case _: [body];
        }

        if (statements.length == 0) {
            return null;
        }

        for (i in 0...statements.length - 1) {
            if (!isFalseGuard(statements[i], arg)) return null;
        }

        return switch unwrap(statements[statements.length - 1]).expr {
            case EReturn(ret) if (ret != null): returnKinds(unwrap(ret), arg);
            case _: null;
        }
    }

    static function returnKinds(ret: Expr, arg: String): Null<Array<Int>> {
        return switch ret.expr {
            case ESwitch(subject, cases, edef):
                var subject = unwrap(subject);
                if (isFieldOf(subject, arg, "expr")) {
                    return switchKinds(cases, edef, p -> p);
                }

                switch subject.expr {
                    case EArrayDecl(values) if (values.length > 0 && isFieldOf(unwrap(values[0]), arg, "expr")): switchKinds(cases, edef, firstElement);
                    case EConst(CIdent(n)) if (n == arg): switchKinds(cases, edef, exprField);
                    case _: null;
                }

            case _: null;
        }
    }

    static function firstElement(pattern: Expr): Expr {
        return switch pattern.expr {
            case EArrayDecl(values) if (values.length > 0): values[0];
            case _: pattern;
        }
    }

    static function exprField(pattern: Expr): Expr {
        return switch pattern.expr {
            case EObjectDecl(fields):
                for (f in fields) {
                    if (f.field == "expr") return f.expr;
                }
                macro _;

            case _: pattern;
        }
    }

    static function isFalseGuard(e: Expr, arg: String): Bool {
        return switch unwrap(e).expr {
            case EIf(cond, body, null): isPure(cond, arg) && isReturnFalse(body);
            case _: false;
        }
    }

    static function isReturnFalse(e: Expr): Bool {
        return switch unwrap(e).expr {
            case EReturn(ret) if (ret != null): isFalse(ret);
            case _: false;
        }
    }

    static function isPure(e: Expr, arg: String): Bool {
        return switch e.expr {
            case EParenthesis(inner) | EUnop(OpNot, false, inner): isPure(inner, arg);
            case EBinop(OpEq | OpNotEq | OpBoolAnd | OpBoolOr, a, b): isPure(a, arg) && isPure(b, arg);
            case EField(owner, _, _): isPure(owner, arg);
            case EConst(CIdent(n)): n == arg || n == "null" || n == "true" || n == "false";
            case _: false;
        }
    }

    static function unwrap(e: Expr): Expr {
        return switch e.expr {
            case EBlock([inner]) | EParenthesis(inner) | EMeta(_, inner): unwrap(inner);
            case _: e;
        }
    }

    static function isFieldOf(e: Expr, owner: String, name: String): Bool {
        return switch e.expr {
            case EField({ expr: EConst(CIdent(o)) }, n, _): o == owner && n == name;
            case _: false;
        }
    }

    static function isFalse(e: Null<Expr>): Bool {
        if (e == null) {
            return false;
        }

        return switch unwrap(e).expr {
            case EConst(CIdent("false")): true;
            case _: false;
        }
    }

    static function switchKinds(cases: Array<Case>, edef: Null<Expr>, select: Expr -> Expr): Null<Array<Int>> {
        if (edef != null && !isFalse(edef)) {
            return null;
        }

        var indices = constructorIndices();
        if (indices == null) {
            return null;
        }

        var kinds: Array<Int> = [];
        for (c in cases) {
            for (value in c.values) {
                for (alternative in alternatives(value)) {
                    for (pattern in alternatives(select(alternative))) {
                        var index = constructorIndex(pattern, indices);
                        if (index == null) {
                            if (!isFalse(c.expr)) return null;
                        } else if (!kinds.contains(index)) {
                            kinds.push(index);
                        }
                    }
                }
            }
        }

        kinds.sort((a, b) -> a - b);
        return kinds;
    }

    static function alternatives(e: Expr): Array<Expr> {
        return switch e.expr {
            case EBinop(OpOr, a, b): alternatives(a).concat(alternatives(b));
            case EParenthesis(inner): alternatives(inner);
            case _: [e];
        }
    }

    static function constructorIndex(pattern: Expr, indices: Map<String, Int>): Null<Int> {
        var name = switch pattern.expr {
            case ECall({ expr: EConst(CIdent(n)) }, _): n;
            case EConst(CIdent(n)): n;
            case _: return null;
        }

        return indices.get(name);
    }

    static function constructorIndices(): Null<Map<String, Int>> {
        return switch Context.getType("hxb.Typed.HxbTypedExprDef") {
            case TEnum(ref, _): [for (name => field in ref.get().constructs) name => field.index];
            case _: null;
        }
    }
}
#end
