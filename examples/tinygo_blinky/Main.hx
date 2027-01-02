import go.Machine;
import go.Slice;
import go.Time;
import go.image.color.RGBA;
import go.tinygo_org.x.drivers.Ws2812;

function main() {
    var pin = Machine.GPIO21;
    pin.configure({ mode: Machine.pinOutput });

    var led = Ws2812.newWS2812(pin);
    var pixels = new Slice<RGBA>(1);
    var colours: Array<RGBA> = [{ R: 30 }, { G: 30 }, { B: 30 }, {}];

    while (true) {
        for (colour in colours) {
            pixels[0] = colour;
            led.writeColors(pixels);
            Time.sleep(500 * Time.millisecond);
        }
    }
}