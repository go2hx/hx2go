import go.Machine;
import go.Time;

function main() {
    var led = Machine.LED;
    led.configure({ mode: Machine.pinOutput });

    while (true) {
        led.high();
        Time.sleep(500 * Time.millisecond);
        led.low();
        Time.sleep(500 * Time.millisecond);
    }
}