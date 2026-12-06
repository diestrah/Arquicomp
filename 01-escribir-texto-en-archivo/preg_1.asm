%define O_WRONLY 1
%define O_CREAT 100o
%define O_APPEND 2000o

section .data
    ; Definimos el mensaje
    msg db "Practica ASM",10
    len equ $-msg

section .text
    global _start

_start:

abrir:
    ; Utilizamos servicio open
    push byte 2
    pop rax

    ; Cargamos el nombre del archivo
    mov rdi, [rsp+16] 
    
    ; Definimos los flags
    mov rsi, O_APPEND | O_CREAT | O_WRONLY
    
    ; Definimos los permisos
    mov rdx, 644o

    syscall


escribir:
    ; Longitud del mensaje
    push byte len
    pop rdx
    
    ; Colocamos el mensaje a guardar
    mov rsi, msg

    ; Guardamos el fd generado
    push rax
    pop rdi

    ; Utilizamos el servicio write
    push byte 1
    pop rax

    syscall


cerrar:
    ; Utilizamos servicio close
    push byte 3
    pop rax
    ; rdi mantiene el fd, por lo tanto no debemos agregar otra instruccion
    syscall

fin:
    push byte 60
    pop rax
    xor edi, edi
    syscall