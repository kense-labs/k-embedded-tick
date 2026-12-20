namespace embedded_tick_core;

import std;

fn tick_valid(v: i64, modulus: i64) -> bool {
    return modulus > 0 && v >= 0 && v < modulus;
}
