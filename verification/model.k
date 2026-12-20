import std;
import ipc_handoff from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let npids = [0, 100, 200];
    let fds = [-1, 4];
    for rdy in 0..2 {
        for fi in 0..2 {
            for pi in 0..3 {
                let np = npids[pi];
                let fd = fds[fi];
                var st = ipc_handoff::ListenerState { owner_pid: 100, listener_fd: fd, ready_for_handoff: rdy == 1, epoch: 1 };
                let exp = np > 0 && fd >= 0 && np != 100 && rdy == 1;
                let r = ipc_handoff::transfer_listener(st, np);
                let post = if exp {
                    r.rc == 0 && st.owner_pid == np && !st.ready_for_handoff && st.epoch == 2
                } else {
                    r.rc > 0 && st.owner_pid == 100 && st.epoch == 1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
