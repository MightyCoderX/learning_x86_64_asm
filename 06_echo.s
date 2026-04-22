.intel_syntax noprefix

.section .text
.global _start
_start:
    mov r12, QWORD PTR [rsp] # get argc
    sub r12, 1
    mov r13, rsp # get argv[1]
    add r13, 16

    mov r14, 0 # i = 0 // args index
    jmp check_arg
print_args:
    mov r15, 0  # j = 0 // arg char index
    jmp check_char
count_arg_chars:
    add r15,1
check_char:
    mov rax,[r13]
    cmp BYTE PTR [rax + r15], 0
    jne count_arg_chars

    mov rdi, 1
    mov rsi, [r13]
    mov rdx, r15
    call write

    mov rdi, 0x20
    call putchar

next_arg:
    add r14, 1
    add r13, 8

check_arg:
    cmp r14, r12  # i < argc?
    jl print_args # if so jump to loop body

    mov rdi, 0xA
    call putchar
    jmp exit

write: // write(rdi: fd, rsi: *buf, rdx: count) -> chars written
    mov rax, 1
    syscall
    ret

putchar: // putchar(rdi: char) -> void
    push rbp
    mov rbp, rsp

    sub rsp, 1
    mov [rsp],rdi
    mov rsi, rsp
    mov rdi, 1
    mov rdx, 1
    mov rax, 1
    syscall
    add rsp, 1

    pop rbp
    ret

exit:
    mov rdi, 0
    mov rax, 60
    syscall
