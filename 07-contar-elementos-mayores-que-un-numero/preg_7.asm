%define O_WRONLY 1
%define O_CREAT 100o
%define O_APPEND 2000o

section .data
    arr db 12,45,7,60,23,81,34,9,50,18
    len equ $ - arr
    salida db 0,0,10

section .text
    global _start

_start:
    mov rbp, [rsp+16]

    xor r15d, r15d
    mov r15b, [rbp]
    sub r15d, '0'
    imul r15d, r15d, 10

    xor r14d, r14d
    mov r14b, [rbp+1]
    sub r14d, '0'
    add r15d, r14d

    mov ecx, len
    xor r14d, r14d
    mov r12, arr

loopcito:
    cmp byte [r12], r15b
    jbe siguiente
    inc r14d

siguiente:
    inc r12
    loop loopcito

    mov eax, r14d
    mov bl, 10
    div bl

    add al, '0'
    add ah, '0'
    mov [salida], al
    mov [salida+1], ah

abrir:
    push byte 2
    pop rax

    mov rdi, [rsp+24]
    mov esi, O_CREAT | O_APPEND | O_WRONLY
    mov edx, 664o
    syscall

    push rax
    pop rbx

escribir:
    push byte 1
    pop rax

    mov rdi, rbx
    mov rsi, salida
    mov edx, 3
    syscall

cerrar:
    push byte 3
    pop rax

    mov rdi, rbx
    syscall

fin:
    push byte 60
    pop rax

    xor edi, edi
    syscall