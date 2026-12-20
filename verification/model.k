import std;
import embedded_tick from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let pts = [-1, 0, 5, 14, 15, 16];
    for pi in 0..6 {
        for ni in 0..6 {
            let p = pts[pi];
            let n = pts[ni];
            let exp = p >= 0 && p < 16 && n >= 0 && n < 16;
            let want = if n >= p { n - p } else { 16 - p + n };
            let r = embedded_tick::elapsed_ticks(p, n, 16);
            let post = if exp { r.rc == 0 && r.ticks == want && r.wrapped == (n < p) && ((p + r.ticks) % 16) == n } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
