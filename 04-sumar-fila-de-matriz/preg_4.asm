%define COLUMNAS 5

section .data
    matriz  db 12,5,34,8,21
            db 7,16,3,19,40
            db 25,9,11,4,13
            db 6,22,15,30,2

    salida  db 0,0,10

section .text
    global _start

_start:
    ; procesamos argv[1]
    mov rbp, [rsp+16]
    xor r15d, r15d
    mov r15b, [rbp]
    sub r15b, '0'

    imul r15, r15, COLUMNAS
    mov ecx, COLUMNAS
    xor eax, eax ; acumulador

sumar:
    add al, [matriz+r15]
    inc r15
    loop sumar

division:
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
    mov rdx, 3
    syscall

fin:
    push byte 60
    pop rax
    xor edi, edi
    syscall