package unit;


import go.Fmt;
import go.Syntax;

function main() {
    var flag = false;

    Syntax.defer(() -> {
        assert(flag == true);
    });

    untyped __go__("{0} = {1}", flag, true);
}
