package hxcoro.run;

import haxe.coro.context.Context;
import haxe.coro.dispatchers.Dispatcher;
import hxcoro.dispatchers.GoroutineDispatcher;
import hxcoro.dispatchers.ThreadPoolDispatcher;
import hxcoro.dispatchers.TrampolineDispatcher;
import hxcoro.elements.DefaultCallStackHandler;
import hxcoro.schedulers.GoScheduler;
import hxcoro.schedulers.ILoop;
import hxcoro.schedulers.RealTimeScheduler;
import hxcoro.schedulers.ThreadAwareScheduler;
import hxcoro.schedulers.VirtualTimeScheduler;
import hxcoro.thread.FixedThreadPool;

class Setup {

    public static final defaultContext = Context.empty.with(new DefaultCallStackHandler());

    public final dispatcher: Dispatcher;
    final finalize: Null<() -> Void>;

    public function new(dispatcher: Dispatcher, ?finalize: () -> Void) {
        this.dispatcher = dispatcher;
        this.finalize = finalize;
    }

    public function adaptContext(context: Context): Context {
        return (defaultContext + context).with(dispatcher);
    }

    public function createContext(): Context {
        return defaultContext.with(dispatcher);
    }

    public function close(): Void {
        if (finalize != null) {
            finalize();
        }
    }

    public static function createTrampoline(): LoopSetup {
        var scheduler = new RealTimeScheduler();
        return new LoopSetup(scheduler, new TrampolineDispatcher(scheduler));
    }

    public static function createVirtualTrampoline(): LoopSetup {
        var scheduler = new VirtualTimeScheduler();
        return new LoopSetup(scheduler, new TrampolineDispatcher(scheduler));
    }

    public static function createThreadPool(numThreads: Int): LoopSetup {
        var scheduler = new ThreadAwareScheduler();
        var pool = new FixedThreadPool(numThreads);
        return new LoopSetup(scheduler, new ThreadPoolDispatcher(scheduler, pool), () -> pool.shutDown(true));
    }

    public static function createGoroutines(): LoopSetup {
        var scheduler = new GoScheduler();
        return new LoopSetup(scheduler, new GoroutineDispatcher(scheduler));
    }

    public static function createDefault(): LoopSetup {
        return createGoroutines();
    }

}

class LoopSetup extends Setup {

    public final loop: ILoop;

    public function new(loop: ILoop, dispatcher: Dispatcher, ?finalize: () -> Void) {
        super(dispatcher, finalize);
        this.loop = loop;
    }

}
