.intel_syntax noprefix

.section .text
.global _start
_start:
    mov rdi, 0

while:
    cmp rdi, 200
    jge exit
    add rdi, 1
    jmp while

exit:
    mov rax, 60
    syscall
