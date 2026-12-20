import std;
import ipc_handoff from "..";

fn main() {
    var st = ipc_handoff::ListenerState { owner_pid: 100, listener_fd: 5, ready_for_handoff: true, epoch: 1 };
    let r = ipc_handoff::transfer_listener(st, 200);
    assert(r.ok && r.new_owner == 200 && r.fd == 5 && r.epoch == 2 && !st.ready_for_handoff);

    let dup = ipc_handoff::transfer_listener(st, 300);
    assert(!dup.ok && dup.rc == 2);
    assert(ipc_handoff::handoff_diagnostic(dup.rc) == "listener not ready for handoff or target equals current owner");
    let e1 = ipc_handoff::transfer_listener(st, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
