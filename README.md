# Kernel eBPF & Tracepoint Auditor (`ebpf_audit.sh`)

A lightweight Bash auditing tool that inspects live Linux kernel compilation flags and verifies active syscall tracepoint hooks used for eBPF security monitoring.

## What It Checks
- **Kernel BPF Support:** Verifies whether `CONFIG_BPF_SYSCALL` is enabled in `/proc/config.gz`.
- **Tracepoint Filesystem:** Checks if `/sys/kernel/tracing/events/syscalls` is mounted and accessible.
- **Syscall Entry Hooks:** Counts total `sys_enter_*` hooks and confirms the presence of high-value security tracepoints (`openat`, `connect`, `socket`, `execve`).

## Usage
```bash
chmod +x ebpf_audit.sh
./ebpf_audit.sh
```
