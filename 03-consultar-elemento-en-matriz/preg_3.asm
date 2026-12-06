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
    
    imul r15, r15, COLUMNAS
    add r15b, r14b
    mov al, [matriz+r15]
    
    mov cl, 10
    div cl

    mov al, '0'
    mov ah, '0'

    mov [salida], ah
    mov [salida+1], al

escribir:
    mov rax, 1
    mov rdi, 1
    mov rsi, salida
    mov rdx, 2
    syscall

fin:
    mov rax, 60
    xor edi, edi
    syscall