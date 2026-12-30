package hx2go.util;

import hxb.Ast.HxbObjectField;
import hxb.Ast.HxbMetaEntry;

class ObjectFieldHelper {

    public static function readGoType(meta: Array<HxbMetaEntry>): Null<{ prefix: String, pascalCase: Bool, imports: Array<String> }> {
        for (m in meta) {
            switch m {
                case { name: ":go.Type", params: [{ expr: EObjectDecl(fields) }] }:
                    var opts = [for (f in fields) f.name => f];
                    return {
                        prefix: readBool(opts["topLevel"]) ? "" : readString(opts["name"]) + ".",
                        pascalCase: readBool(opts["pascalCase"], true),
                        imports: readStringList(opts["imports"])
                    };

                case _: null;
            }
        }

        return null;
    }

    public static function readString(field: HxbObjectField): String {
        return switch field?.expr?.expr {
            case EConst(CString(x, _)): x;
            case _: "";
        };
    }

    public static function readBool(field: HxbObjectField, defaultValue: Bool = false): Bool {
        return switch field?.expr?.expr {
            case EConst(CIdent(x)): x == "true";
            case _: defaultValue;
        }
    }

    public static function readStringList(field: HxbObjectField): Array<String> {
        return switch field?.expr?.expr{
            case EArrayDecl(items):
                var out = [];
                for (item in items) {
                    switch item?.expr {
                        case EConst(CString(x, _)): out.push(x);
                        case _:
                    }
                }

                out;

            case _: [];
        }
    }

}
