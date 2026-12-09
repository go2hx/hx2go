package hx2go;

@:autoBuild(hx2go.CompilerPassMacro.build())
abstract class CompilerPass implements ICompilerPass {

    private var context: Context;

    public function new(context: Context) {
        this.context = context;
    }

    public function matchKinds(): Null<Array<Int>> {
        return null;
    }

}
