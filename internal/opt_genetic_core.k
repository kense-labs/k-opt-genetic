namespace opt_genetic_core;

import std;

inline fn popcount(x: i64, bits: i64) -> i64 {
    var c: i64 = 0;
    for b in 0..bits {
        if ((x >> b) & 1) != 0 { c += 1; }
    }
    return c;
}

inline fn lcg_next(st: i64&) -> i64 {
    st = (st * 1103515245 + 12345) & 2147483647;
    return st;
}
