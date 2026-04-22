.global _start
.intel_syntax noprefix

_start:
    mov rdi, 1
    mov rax, 60
    syscall

