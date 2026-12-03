global _start

extern WriteFile
extern GetStdHandle

section .data
message: db "x = "
minus: db "-"
result: dq 0

section .text

_start:
    sub rsp, 56
    mov [rsp + 40], rbx

    mov rcx, -11
    call GetStdHandle
    mov rbx, rax

    mov rcx, rbx
    mov rdx, message
    mov r8d, 4
    xor r9, r9
    mov qword [rsp + 32], 0
    call WriteFile

    mov rax, 10
    neg rax
    cqo
    mov rcx, 2
    idiv rcx

    cmp rax, 0
    jge greater

    neg rax
    add rax, 48
    mov r10, result
    mov [r10], rax

    mov rcx, rbx
    mov rdx, minus
    mov r8d, 1
    xor r9, r9
    mov qword [rsp + 32], 0
    call WriteFile
    jmp end

greater:
    add rax, 48
    mov r10, result
    mov [r10], rax

end:
    mov rcx, rbx
    mov rdx, result
    mov r8d, 1
    xor r9, r9
    mov qword [rsp + 32], 0
    call WriteFile
    mov rbx, [rsp + 40]
    add rsp, 56
    ret