namespace ipc_handoff_core;

import std;

inline fn pid_and_fd_ok(pid: i64, fd: i64) -> bool {
    return pid > 0 && fd >= 0;
}
