section .data
    datos dw 300, 68, 1024, 65535

    tamDatos equ $ - datos       ; DB = 15 bytes
                                 ; DW = 30 bytes
                                 ; DD = 60 bytes
                                 ; DQ = 120 bytes

    tamElemento equ 2            ; DB = 1
                                 ; DW = 2
                                 ; DD = 4
                                 ; DQ = 8

    cantDatos equ tamDatos / tamElemento

    tamNumero equ 6              ; DB = 4  (3 digitos + LF)
                                 ; DW = 6  (5 digitos + LF)
                                 ; DD = 11 (10 digitos + LF)
                                 ; DQ = 21 (20 digitos + LF)

    tamBuffer equ cantDatos * tamNumero

section .bss
    buffer resb tamBuffer        ; Reservar espacio para todos los numeros

section .text
global _start

_start:
    mov edi, datos               ; DM inicial del arreglo
    mov ecx, cantDatos           ; Cantidad de elementos pendientes

    mov esi, buffer + tamBuffer  ; DM posterior al ultimo byte del buffer

    push 10
    pop rbx                      ; Divisor = 10 para el ITOA

_recorrer:
    movzx eax, word [rdi]        ; Recuperar elemento del arreglo
                                 ; DB: movzx eax, byte [rdi]
                                 ; DW: movzx eax, word [rdi]
                                 ; DD: mov eax, dword [rdi]
                                 ; DQ: mov rax, qword [rdi]

    dec esi                      ; Retroceder una posicion del buffer
    mov byte [rsi], 10           ; Colocar salto de linea

_itoa:
    xor edx, edx                 ; Limpiar parte alta del dividendo
    div ebx                      ; EAX = cociente, EDX = residuo
                                 ; DQ: div rbx

    add dl, '0'                  ; Convertir residuo a ASCII

    dec esi                      ; Retroceder en el buffer
    mov [rsi], dl                ; Almacenar digito ASCII

    test eax, eax                ; Verificar si quedan digitos
                                 ; DQ: test rax, rax

    jnz _itoa                    ; Continuar conversion del numero

_avanzar:
    add edi, tamElemento         ; Avanzar al siguiente elemento
    loop _recorrer               ; RCX-- y repetir si RCX != 0

_imprimir:
    mov edx, buffer + tamBuffer  ; DM posterior al buffer
    sub edx, esi                 ; Cantidad REAL de bytes utilizados

    push 1
    pop rax                      ; Syscall WRITE

    mov edi, eax                 ; STDOUT = 1
    syscall                      ; Imprimir todo el arreglo invertido

_fin:
    push 60
    pop rax                      ; Syscall EXIT

    xor edi, edi                 ; Codigo de salida = 0
    syscall