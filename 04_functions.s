.intel_syntax noprefix

.section .text
.global _start
_start:
    mov     rdi, 10
    mov     rsi, 20
    call    add

    mov     rdi, rax
    mov     rax, 60
    syscall


add:
    mov     rax, rdi
    add     rax, rsi
    ret
