.intel_syntax noprefix

.section .text
.global _start
_start:
    // allocate buffer[20] on stack, use rax to store size
    mov     rdx, 20
    sub     rsp, rdx

    // read(rdi: fd, rsi: *buf, rdx: count) -> rax: bytes read
    mov     rdi, 0
    mov     rsi, rsp
    mov     rax, 0 # read syscall
    syscall

    // write(rdi: fd, rsi: *buf, rdx: count) -> rax: bytes written
    mov     rdi, 1
    mov     rsi, rsp
    mov     rdx, rax # get count of bytes read
    mov     rax, 1
    syscall

    mov     rdi, 0 # exit syscall
    mov     rax, 60
    syscall # exit(0)
