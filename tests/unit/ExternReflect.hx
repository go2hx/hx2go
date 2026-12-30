package unit;

import go.Syntax;

function main() {
    assert(Reflect.callMethod(null, Reflect.field(String, 'fromCharCode'), [65]) == 'A');

    var strings: Dynamic = go.Strings;
    assert(strings.toUpper('abc') == 'ABC');
    assert(strings.repeat('ab', 3) == 'ababab');
    assert(Reflect.field(go.Strings, 'ToUpper') != null);
    assert(Reflect.field(go.Strings, 'nope') == null);

    // go.Tuple
    var cut: Dynamic = strings.cut('k=v', '=');
    assert(cut.before == 'k');
    assert(cut.after == 'v');
    assert(cut.found == true);

    // go.Result
    var atoi: Dynamic = Reflect.field(go.Strconv, 'atoi');
    assert(atoi('12').result == 12);
    assert(atoi('12').error == null);
    assert(atoi('zz').error != null);

    // variadic
    assert(Reflect.callMethod(null, Reflect.field(go.Fmt, 'sprintf'), ['%v-%v', 1, 'x']) == '1-x');

    // constants
    assert(Reflect.field(go.Math, 'maxInt32') == 2147483647);
    assert(Std.string(Reflect.field(go.Math, 'maxUint64')) == '18446744073709551615');
    assert(Std.string(Reflect.field(go.Math, 'minInt64')) == '-9223372036854775808');

    // variables
    assert(Reflect.field(go.Os, 'stdout') != null);

    // members
    var second: Dynamic = go.Time.second;
    assert(second.seconds() == 1);
}