package unit;

private interface Link {
    public var next:Link;
}
private class Node implements Link {
    public var next:Link;
    public function new() {}
}
private function get():Null<Link> return null;
private function empty(n:Link) return n.next == null;
private function toDynamic(n:Link):Dynamic return n;

function main() {
    assert(get() == null);
    var node = new Node();
    assert(empty(node));
    node.next = new Node();
    assert(!empty(node));
    var link:Link = null;
    assert(toDynamic(link) == null);
}
