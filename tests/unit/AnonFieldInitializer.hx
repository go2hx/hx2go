package unit;

private typedef Profile = { var enabled:Bool; }
private class Settings {
    public static var profile:Profile = { enabled: true };
}
private class Box {
    public var enabled = Settings.profile.enabled;
    public function new() {}
}

function main() {
    assert(new Box().enabled);
    Settings.profile.enabled = false;
    assert(!new Box().enabled);
}
