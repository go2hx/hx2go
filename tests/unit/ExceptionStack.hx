package unit;

import haxe.Exception;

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
                assert(line == 8);
            case _:
                assert(false);
        }
    }
}
