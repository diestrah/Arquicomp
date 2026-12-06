
section .text
    global _start

_start:
    mov rbp, [rsp+24]
    mov r15b, [rbp] ; Leemos el caracter
    
    mov rbp, [rsp+16] ; almacena nombArch
    mov rdi, rbp ; lo usamos por calling conventions
    call posFinNombre
    xor r13, r13
    mov r13b, al

    mov r14b, '1'

    mov byte [rbp+r13+1], 0
    
nuevo_archivo:
    mov [rbp+r13], r14b

abrir:
    mov rax, 2
    mov rdi, rbp
    mov rsi, 100o
    mov rdx, 644o 
    syscall

    mov rbx, rax

cerrar:
    mov rax, 3
    mov rdi, rbx
    syscall

condicion:
    inc r14b
    cmp r14b, r15b
    jg fin
    jmp nuevo_archivo 

fin:
    mov rax, 60
    xor edi, edi
    syscall


posFinNombre:
    xor eax, eax
iteracion: 
    inc al 
    inc rdi
    cmp byte [rdi], 0
    jnz iteracion 
    ret