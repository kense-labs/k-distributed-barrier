import std;
import distributed_barrier from "..";

fn main() {
    var b = distributed_barrier::Barrier { parties: 3, .. };
    assert(distributed_barrier::arrive_once(b, 0).arrived == 1);
    let dup = distributed_barrier::arrive_once(b, 0);
    assert(dup.ok && dup.duplicate && dup.arrived == 1 && !dup.released);
    assert(!distributed_barrier::arrive_once(b, 1).released);
    let fin = distributed_barrier::arrive_once(b, 2);
    assert(fin.ok && fin.arrived == 3 && fin.released);

    let bad = distributed_barrier::arrive_once(b, 5);
    assert(!bad.ok && bad.rc == 1);
    assert(distributed_barrier::barrier_diagnostic(bad.rc) == "participant id outside barrier party bounds");
    print("E2E OK");
}
