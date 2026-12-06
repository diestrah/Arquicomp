%define O_WRONLY 1 
%define O_CREAT  100o
%define O_APPEND 2000o


section .bss
    palabra resb 32

section .text
    global _start

_start:
    mov rbp, [rsp+16]
    xor r15, r15
    xor r14, r14

longitud:
    cmp byte [rbp], 0
    je formar_palabra
    inc rbp
    inc r15
    jmp longitud

formar_palabra:
    dec rbp
    mov al, [rbp]
    mov [palabra+r14], al
    inc r14
    cmp r14, r15
    jne formar_palabra

    mov [palabra+r15], 10
    inc r15
    
_abrir:
    mov rax, 2
    mov rdi, [rsp+24]
    mov rsi, O_APPEND | O_CREAT | O_WRONLY
    mov rdx, 664o
    syscall

    mov rbx, rax

_escribir:
    mov rax, 1
    mov rdi, rbx
    mov rsi, palabra
    mov rdx, r15
    syscall

_cerrar:
    mov rax, 3
    mov rdi, rbx
    syscall

_fin:
    mov rax, 60
    xor edi, edi
    syscall
