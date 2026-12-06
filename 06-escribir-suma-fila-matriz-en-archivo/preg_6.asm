%define COLUMNAS 5
%define O_WRONLY 1  
%define O_CREAT 100o
%define O_APPEND 2000o

section .data
    matriz  db 12,5,34,8,21
            db 7,16,3,19,40
            db 25,9,11,4,13
            db 6,22,15,30,2

    salida db 0,0,10

section .text
    global _start

_start:
    mov rbp, [rsp+16]
    xor r15d, r15d
    mov r15b, [rbp]
    sub r15b, '0'

    imul r15, r15, COLUMNAS
    mov ecx, COLUMNAS
    xor eax, eax

loopcito:
    add al, [matriz+r15]
    inc r15b
    loop loopcito

    mov bl, 10
    div bl

    add ah, '0'
    add al, '0'

    mov [salida], al
    mov [salida+1], ah

abrir:
    push byte 2
    pop rax

    mov rdi, [rsp+24]
    mov rsi, O_WRONLY | O_CREAT | O_APPEND
    mov rdx, 664o
    syscall
    
    push rax
    pop rbx

escribir:
    push byte 1
    pop rax

    mov rdi, rbx 
    mov rsi, salida
    mov rdx, 3
    syscall

fin:
    push byte 60
    pop rax
    xor edi, edi
    syscall