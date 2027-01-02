import go.Time;

function main() {
    trace("hello from haxe");
    Sys.println("hello UEFI");

    while (true) {
        Time.sleep(Time.second);
    }
}