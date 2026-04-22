.global _start
.intel_syntax noprefix

.section .rodata
    .str: .string "Hello, World!\n"

.section .text
_start:
    mov     rdi, 1
    mov     rsi, OFFSET .str
    mov     rdx, 14
    mov     rax, 1
    syscall ; write
    mov     rdi, 0
    mov     rax, 60
    syscall ; exit

