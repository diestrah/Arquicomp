%define O_WRONLY 1
%define O_CREAT 100o
%define O_APPEND 2000o

section .data
    arr db 12,45,7,60,23,81,34,9,50,18
    len equ $ - arr

    salida db 0,0,10,0,0,10 

section .text
    global _start

_start:
    mov rbp, [rsp+16]
    xor r15d, r15d
    mov r15b, [rbp]
    sub r15b, '0'
    imul r15, r15, 10
    mov r14b, [rbp+1]
    sub r14b, '0'
    add r15b, r14b

    ; Inicializamos data para el loop
    mov ecx, len
    xor r14w, r14w ; acumulador de mayores
    xor r13w, r13w ; acumulador de menores
    
    mov r12, arr

loopcito:
    cmp r15b, byte [r12]
    jg es_mayor
    inc r13
    jmp fin_loopcito
es_mayor:
    inc r14 
fin_loopcito:
    inc r12
    loop loopcito

    
    ; ahora preparamos la salida
    mov bl, 10    
    mov rax, r14; cargamos los mayores
    div bl
    add al, '0'
    add ah, '0'
    mov [salida], al
    mov [salida+1], ah

    mov rax, r13
    div bl
    add al, '0'
    add ah, '0'
    mov [salida+3], al
    mov [salida+4], ah

abrir:
    push byte 2
    pop rax
    mov rdi, [rsp+24]
    mov rsi, O_CREAT | O_APPEND | O_WRONLY
    mov rdx, 664o
    syscall

    push rax
    pop rbx

escribir:
    push byte 1
    pop rax
    
    mov rdi, rbx 
    mov rsi, salida
    mov rdx, 6
    syscall

cerrar:
    push byte 3
    pop rax

    push rbx
    pop rdi
    
    syscall

fin:
    push byte 60
    pop rax
    xor edi, edi
    syscall