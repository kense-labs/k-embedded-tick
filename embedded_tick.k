namespace embedded_tick;

import std;
import .internal.embedded_tick_core;

struct TickDelta {
    ok:      bool = false,
    rc:      i64  = 0,
    ticks:   i64  = 0,
    wrapped: bool = false,
}

inline fn tick_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "counter reading out of 0..modulus-1 bounds";
}

inline fn elapsed_ticks(prev: i64, now: i64, modulus: i64) -> TickDelta {
    if !embedded_tick_core::tick_valid(prev, modulus) || !embedded_tick_core::tick_valid(now, modulus) {
        return TickDelta { ok: false, rc: 1, .. };
    }
    let wrapped = now < prev;
    let delta = if now >= prev { now - prev } else { (modulus - prev) + now };
    return TickDelta { ok: true, rc: 0, ticks: delta, wrapped: wrapped };
}
