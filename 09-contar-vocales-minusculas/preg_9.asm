%define O_WRONLY 1
%define O_CREAT  100o
%define O_APPEND 2000o

section .data  
    salida db '0','0',10

section .text
    global _start

_start:
    mov rbp, [rsp+16]
    xor r15, r15

contar_vocales:
    mov cl, [rbp]
    cmp cl, 'a'
    je es_vocal
    cmp cl, 'e'
    je es_vocal
    cmp cl, 'i'
    je es_vocal
    cmp cl, 'o'
    je es_vocal
    cmp cl, 'u'
    je es_vocal

    jmp siguiente

es_vocal:
    inc r15
    
siguiente:
    inc rbp
    cmp byte [rbp], 0
    jne contar_vocales
    
; Se terminaron de contar las vocales
    mov rax, r15
    mov cl, 10
    div cl
    add [salida], al
    add [salida+1], ah

_abrir:
    mov rax, 2
    mov rdi, [rsp+24]
    mov rsi, O_WRONLY | O_CREAT | O_APPEND
    mov rdx, 664o
    syscall
    mov rbx, rax

_escribir:
    mov rax, 1
    mov rdi, rbx
    mov rsi, salida
    mov rdx, 3 
    syscall

_cerrar:
    mov rax, 3
    mov rdi, rbx
    syscall

_fin:
    mov rax, 60
    syscall