package hx2go;

abstract class CompilerPass implements ICompilerPass {

    private var context: IContext;

    public function new(context: IContext) {
        this.context = context;
    }

}
