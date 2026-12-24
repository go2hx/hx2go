package hx2go;

import hxb.HxbModuleType;
import hxb.HxbType;
import hxb.TypePath;
import hxb.Typed.HxbTypedExpr;

/**
    What passes, writers and helpers need from `Context`
**/
interface IContext {
    public var sourcemaps: Bool;
    public var sourcelineComments: Bool;
    public var res: Map<String, haxe.io.Bytes>;

    public function resolve(tp: TypePath): HxbModuleType;
    public function resolvedInstanceName(tp: TypePath): String;
    public function normalize(t: HxbType): HxbType;
    public function isGenericTemplate(def: HxbClass): Bool;
    public function omitVTable(cls: HxbClass): Bool;

    public function submitNode(child: HxbTypedExpr, recursive: Bool = false, passOffset: Int = 0): Void;
    public function nextTempId(): Int;

    public function goType(t: HxbType): String;
    public function goModuleType(tp: TypePath, params: Array<HxbType>): String;

    public function importedPackageNames(): Array<String>;
    public function defineImport(module: ContextFrame, goImport: String): Void;
    public function defineImportOnModule(moduleKey: String, goImport: String): Void;
}
