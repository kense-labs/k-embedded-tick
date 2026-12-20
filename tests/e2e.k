import std;
import embedded_tick from "..";

fn main() {
    let d1 = embedded_tick::elapsed_ticks(14, 2, 16); // wrapped: (16-14)+2 = 4
    assert(d1.ok && d1.ticks == 4 && d1.wrapped);
    let d2 = embedded_tick::elapsed_ticks(3, 10, 16);
    assert(d2.ok && d2.ticks == 7 && !d2.wrapped);

    let bad = embedded_tick::elapsed_ticks(16, 2, 16);
    assert(!bad.ok && bad.rc == 1);
    assert(embedded_tick::tick_diagnostic(bad.rc) == "counter reading out of 0..modulus-1 bounds");
    print("E2E OK");
}
