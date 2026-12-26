package unit;

import haxe.Exception;

private class ErrorField extends Exception {
    public final error:String;

    public function new(error:String) {
        super("message");
        this.error = error;
    }
}

private function fail() {
    if (true) {}

    throw new Exception("fail");
}

function main() {
    try {
        fail();
    } catch (e:Exception) {
        switch (e.stack.asArray()[0]) {
            case FilePos(Method(cls, method), _, line):
                assert(cls == "unit._ExceptionStack.ExceptionStack_Fields_");
                assert(method == "fail");
                assert(line != 0);
            case _:
                assert(false);
        }
    }

    var thrown = new ErrorField("field");
    try {
        throw thrown;
    } catch (e:Exception) {
        assert(e == thrown);
        assert((cast e : ErrorField).error == "field");
        assert(e.message == "message");
    }
}
