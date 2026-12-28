package unit;

function main() {
    var value = "";
    try { value = "a {1} b {0}"; } catch (e:Dynamic) { value = "caught"; }
    assert(value == "a {1} b {0}");
}
