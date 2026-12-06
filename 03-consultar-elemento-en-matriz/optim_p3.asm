%define COLUMNAS 5

section .data
    matriz  db 12,5,34,8,21
            db 7,46,3,19,60
            db 25,9,81,4,13
            db 6,72,15,30,2

    salida db 0,0,10

section .text
    global _start

_start:
    mov rbp, [rsp+16]
    mov r15b, [rbp]
    sub r15b, '0' ; fila

    mov rbp, [rsp+24]
    mov r14b, [rbp]
    sub r14b, '0'  ; columna
    
    ; calc fila * 5 + columnas
    imul r15, r15, COLUMNAS
    add r15b, r14b
    
    xor eax, eax
    mov al, [matriz+r15]
    mov bl, 10
    div bl

    add al, '0'
    add ah, '0'
    mov [salida], al
    mov [salida+1], ah

escribir:
    push byte 1
    pop rax

    push rax
    pop rdi

    mov rsi, salida

    push byte 3
    pop rdx
    syscall

fin:
    push byte 60
    pop rax

    xor edi, edi
    syscall