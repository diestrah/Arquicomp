%define O_WRONLY 1
%define O_CREAT 100o

section .bss
    buffer resb 32

section .text
    global _start

_start:
    mov rbp, [rsp+24]
    mov r15b, [rbp] ; Leemos el caracter
    
    mov rbp, [rsp+16] ; almacena nombArch

    push rbp
    pop rdi
    call posFinNombre
    xor r13, r13
    
    mov r13b, al
    mov r14b, '1'
    
nuevo_archivo:
    mov [buffer+r13], r14b

abrir:
    push byte 2
    pop rax

    mov rdi, buffer
    mov rsi, O_CREAT | O_WRONLY
    mov rdx, 644o 
    syscall

    push rax
    pop rbx

cerrar:
    push byte 3
    pop rax
    
    push rbx
    pop rdi

    syscall

condicion:
    inc r14b
    cmp r14b, r15b
    jg fin
    jmp nuevo_archivo 

fin:
    push byte 60
    pop rax
    xor edi, edi
    syscall


posFinNombre:
    xor eax, eax
iteracion: 
    mov r12b, [rdi]
    mov [buffer+rax], r12b
    inc al 
    inc rdi
    cmp byte [rdi], 0
    jnz iteracion 
    ret