namespace distributed_barrier;

import std;
import .internal.distributed_barrier_core;

struct Barrier {
    parties:      i64 = 3,
    arrived_mask: i64 = 0,
}

struct BarrierReply {
    ok:        bool = false,
    rc:        i64  = 0,
    arrived:   i64  = 0,
    released:  bool = false,
    duplicate: bool = false,
}

inline fn barrier_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "participant id outside barrier party bounds";
}

inline fn arrive_once(b: Barrier&, node_id: i64) -> BarrierReply {
    if b.parties <= 0 || b.parties > 8 || node_id < 0 || node_id >= b.parties {
        return BarrierReply { ok: false, rc: 1, .. };
    }
    let bit = 1 << node_id;
    let dup = (b.arrived_mask & bit) != 0;
    b.arrived_mask = b.arrived_mask | bit;
    let cnt = distributed_barrier_core::count_bits(b.arrived_mask, b.parties);
    let released = cnt == b.parties;
    return BarrierReply { ok: true, rc: 0, arrived: cnt, released: released, duplicate: dup };
}
