import std;
import distributed_barrier from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mask in 0..8 {
        for nid in 0..4 {
            var b = distributed_barrier::Barrier { parties: 3, arrived_mask: mask };
            let exp = nid < 3;
            let nm = if exp { mask | (1 << nid) } else { mask };
            let wdup = exp && (mask & (1 << nid)) != 0;
            let wcnt = (nm & 1) + ((nm >> 1) & 1) + ((nm >> 2) & 1);
            let wrel = exp && wcnt == 3;
            let r = distributed_barrier::arrive_once(b, nid);
            let post = if exp {
                r.rc == 0 && r.arrived == wcnt && r.released == wrel && r.duplicate == wdup && b.arrived_mask == nm
            } else {
                r.rc > 0 && b.arrived_mask == mask
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
