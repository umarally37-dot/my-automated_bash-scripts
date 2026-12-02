#!/bin/bash
set -e

TRACE_DIR="/sys/kernel/tracing/events/syscalls"

audit_kernel_bpf() {
    echo "[*] Auditing Live Kernel eBPF Compilation Flags..."
    local bpf_syscall
    bpf_syscall=$(zgrep "^CONFIG_BPF_SYSCALL=" /proc/config.gz || echo "NOT_FOUND")
    echo "[+] Core BPF Syscall Status: $bpf_syscall"

    echo -e "\n[*] Checking Kernel Syscall Tracepoint Hooks..."
    if [ -d "$TRACE_DIR" ]; then
        local hook_count
        hook_count=$(sudo ls "$TRACE_DIR" | grep -c "sys_enter_" || true)
        echo "[+] Active Kernel Syscall Entry Hooks Available: $hook_count"
        echo "[+] Critical Security Hooks Verified:"
        sudo ls "$TRACE_DIR" | grep -E "sys_enter_(openat|connect|socket|execve)$"
    else
        echo "[WARN] Tracing filesystem not mounted at $TRACE_DIR"
    fi
}

echo "=========================================="
echo "    KERNEL eBPF & TRACEPOINT AUDITOR      "
echo "=========================================="
audit_kernel_bpf
