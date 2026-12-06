section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 456, 123, 567
          dw 345, 567
    tamDatos equ $ - datos                  ;total de 30 Bytes = 15 elementos * 2 bytes(dw)
    tamElemento equ 2                       ;constante tamElemento = 2
    cantDatos equ tamDatos / tamElemento    ;cantDatos -> 15 = 30/2
    
    ;otra forma más directa es:
    ;cantDatos equ ($ - datos) / 2
    ;tenga en cuenta que eso del 2 varia segun el tamaño del tipo de dato 
    ;utilizado db,dd,dq

section .bss
    buffer resb 21

section .text
global _start

_start:
    ; Recuperar cantidad de elementos
    mov r12, cantDatos
    ; Preparar buffer
    mov rax, r12
    mov rbx, 10

    mov rsi, buffer
    add rsi, 20
    mov byte[rsi], 10
    mov r13, 1   

_itoa:
    xor rdx, rdx
    div rbx
    add dl, '0'
    dec rsi
    mov [rsi], dl
    inc r13

    cmp rax, 0
    jne _itoa
    ; Convertir entero a ASCII

_imprimir:
    mov rax, 1
    mov rdi, 1
    mov rdx, r13
    syscall
    ; Syscall WRITE

_fin:
    mov rax, 60
    xor rdi, rdi
    syscall
    ; Syscall EXIT