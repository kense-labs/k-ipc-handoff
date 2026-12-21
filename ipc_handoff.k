namespace ipc_handoff;

import std;
import .internal.ipc_handoff_core;

struct ListenerState {
    owner_pid:         i64  = 100,
    listener_fd:       i64  = 3,
    ready_for_handoff: bool = true,
    epoch:             i64  = 1,
}

struct HandoffResult {
    ok:        bool = false,
    rc:        i64  = 0,
    new_owner: i64  = 0,
    fd:        i64  = -1,
    epoch:     i64  = 0,
}

inline fn handoff_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid target pid or listener descriptor"; }
    return "listener not ready for handoff or target equals current owner";
}

inline fn transfer_listener(h: ListenerState&, new_pid: i64) -> HandoffResult {
    if !ipc_handoff_core::pid_and_fd_ok(new_pid, h.listener_fd) {
        return HandoffResult { ok: false, rc: 1, .. };
    }
    if h.owner_pid == new_pid || !h.ready_for_handoff {
        return HandoffResult { ok: false, rc: 2, .. };
    }
    h.owner_pid = new_pid;
    h.ready_for_handoff = false;
    h.epoch += 1;
    return HandoffResult { ok: true, rc: 0, new_owner: new_pid, fd: h.listener_fd, epoch: h.epoch };
}
