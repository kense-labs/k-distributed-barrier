namespace distributed_barrier_core;

import std;

inline fn count_bits(mask: i64, n: i64) -> i64 {
    var c: i64 = 0;
    for i in 0..n { if (mask & (1 << i)) != 0 { c += 1; } }
    return c;
}
