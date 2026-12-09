package unit;

import go.Syntax;
import go.Chan;

function main() {
    var c = new Chan<Int>(1);
    var done = new Chan<Bool>();
    Syntax.go(() -> {
        var expected = 0;
        while (true) {
            var tmp = c.tryReceive();
            if (!tmp.ok) {
                break;
            }
            assert(tmp.value == ++expected);
        }
        done.send(true);
    });

    for (i in 0...4)
        c.send(i + 1);
    
    c.close();

    assert(done.receive());
}