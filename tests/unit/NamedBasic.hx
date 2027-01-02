package unit;

import go.Time;
import go.time.Duration;
import go.time.Month;

private function double(d: Duration): Duration {
    return d * 2;
}

function main() {
    var second = Time.second;
    var half = 500 * Time.millisecond;

    assert((second + half).string() == "1.5s");
    assert((half - second).string() == "-500ms");
    assert((second * 90).string() == "1m30s");
    assert((second / 4).string() == "250ms");
    assert((second % (300 * Time.millisecond)).string() == "100ms");

    var total: Duration = 0;
    total += second;
    total += half;
    assert(total.string() == "1.5s");

    assert(half < second);
    assert(second >= half);
    assert(second == 2 * half);
    assert(second != half);

    var d = Time.parseDuration("1h30m").sure();
    assert(d.hours() == 1.5);
    assert(d.minutes() == 90.0);
    assert((1600 * Time.millisecond).round(second).string() == "2s");
    assert((half - second).abs().milliseconds() == 500);

    var hours = d.hours;
    assert(hours() == 1.5);

    var n: Duration = 1500;
    var basic: go.Int64 = n;
    assert(basic == 1500);
    assert(double(21).nanoseconds() == 42);

    var any: Dynamic = d;
    var back: Duration = cast any;
    assert(back.hours() == 1.5);

    var month: Month = 3;
    assert(month.string() == "March");
    assert((month + 1).string() == "April");
}