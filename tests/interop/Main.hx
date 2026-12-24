
import go.Error;
import go.Result;
import go.github_com.go2hx.hx2go.tests.interop.Struct;
import go.github_com.go2hx.hx2go.tests.Interop;
import go.GoInt;

function main() {
    testFuncWithResultReturnType();
}

function testFuncWithResultReturnType() {
    var s = new Struct();
    s.isMatching = Interop.isMatching;
    trace(s.isMatching(1, 1).sure());

    s.isMatching = isMatching;
    s.isMatching(1, 0).sure();
}

class Main {
    @:go.Export
    @:go.Tuple('day', 'month', 'year')
    function cool(): Result<Int> {
       return Ok(5);
    }
}

function isMatching(x:GoInt, y:GoInt): Result<GoInt, Error> {
    return Ok(x);
}