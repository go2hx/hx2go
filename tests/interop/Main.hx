
import go.Error;
import go.Result;
import go.github_com.go2hx.hx2go.tests.interop.Struct;
import go.github_com.go2hx.hx2go.tests.Interop;

function main() {
    testFuncWithResultReturnType();
}

 // TODO uncomment once CI passes
function testFuncWithResultReturnType() {
    var s = new Struct();
    // s.isMatching = Interop.isMatching;
    // trace(s.isMatching(1, 1).sure());

    // s.isMatching = isMatching;
    // s.isMatching(1, 0).sure();
}

// function isMatching(x:Int, y:Int):Result<Int, Error> {
//     return Ok(x);
// }