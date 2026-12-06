section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 200, 123, 567
          dw 345, 200, 200, 200, 1000

    tamDatos equ $ - datos       ; Tamaño total del arreglo
                                 ; DB = 15 bytes
                                 ; DW = 30 bytes
                                 ; DD = 60 bytes
                                 ; DQ = 120 bytes

    tamElemento equ 2            ; DB = 1 byte  (8 bits)
                                 ; DW = 2 bytes (16 bits)
                                 ; DD = 4 bytes (32 bits)
                                 ; DQ = 8 bytes (64 bits)

    cantDatos equ tamDatos / tamElemento
                                 ; Cantidad de elementos = 15

section .bss
    buffer resb 6                ; DB = 4 bytes  (3 digitos + LF)
                                 ; DW = 6 bytes  (5 digitos + LF)
                                 ; DD = 11 bytes (10 digitos + LF)
                                 ; DQ = 21 bytes (20 digitos + LF)

section .text
global _start

_start:
    mov esi, datos               ; DM inicial del puntero externo
    mov r8d, cantDatos           ; Elementos pendientes del bucle externo

    xor ebp, ebp                 ; Frecuencia maxima = 0
    xor eax, eax                 ; Moda encontrada = 0

_externo:
    movzx ebx, word [rsi]        ; Recuperar elemento que evaluaremos

                                 ; DB: movzx ebx, byte [rsi]
                                 ; DW: movzx ebx, word [rsi]
                                 ; DD: mov ebx, dword [rsi]
                                 ; DQ: mov rbx, qword [rsi]

    mov edi, datos               ; Reiniciar puntero interno
    mov ecx, cantDatos           ; Reiniciar contador interno
    xor edx, edx                 ; Reiniciar frecuencia actual

_interno:
    cmp word [rdi], bx           ; Comparar elemento interno con externo

                                 ; DB: cmp byte  [rdi], bl
                                 ; DW: cmp word  [rdi], bx
                                 ; DD: cmp dword [rdi], ebx
                                 ; DQ: cmp qword [rdi], rbx

    jne _avanzarInterno          ; Si son diferentes, no incrementar
    inc edx                      ; Incrementar frecuencia actual

_avanzarInterno:
    add edi, tamElemento         ; Avanzar puntero interno
                                 ; DB = avanzar 1 byte
                                 ; DW = avanzar 2 bytes
                                 ; DD = avanzar 4 bytes
                                 ; DQ = avanzar 8 bytes

    loop _interno                ; RCX-- y repetir si RCX != 0

_compararFrecuencias:
    cmp edx, ebp                 ; Comparar frecuencia actual y maxima

    cmova eax, ebx               ; Actualizar moda si actual > maxima
                                 ; DQ: cmova rax, rbx

    cmova ebp, edx               ; Actualizar frecuencia maxima

_avanzarExterno:
    add esi, tamElemento         ; Avanzar puntero externo
    dec r8d                      ; Decrementar contador externo
    jnz _externo                 ; Repetir si quedan elementos

_guardar:
    push rbp                     ; Guardar frecuencia maxima en la pila

    push 2
    pop r8                       ; Cantidad de numeros por imprimir

_preparar:
    push 10
    pop rbx                      ; Divisor = 10

    mov esi, buffer + 5          ; DM del ultimo byte del buffer
                                 ; DB: buffer + 3
                                 ; DW: buffer + 5
                                 ; DD: buffer + 10
                                 ; DQ: buffer + 20

    mov byte [rsi], 10           ; Almacenar salto de linea

    push 1
    pop rcx                      ; Contador de caracteres (incluye LF)

_itoa:
    xor edx, edx                 ; Limpiar parte alta del dividendo
    div ebx                      ; EAX = cociente, EDX = residuo
                                 ; DQ: div rbx

    add dl, '0'                  ; Convertir residuo a ASCII
    dec esi                      ; Retroceder una posicion
    mov [rsi], dl                ; Almacenar digito ASCII

    inc ecx                      ; Incrementar cantidad de caracteres

    test eax, eax                ; Verificar si quedan digitos
                                 ; DQ: test rax, rax

    jnz _itoa                    ; Continuar conversion

_imprimir:
    mov edx, ecx                 ; Cantidad de bytes por imprimir

    push 1
    pop rax                      ; Syscall WRITE

    mov edi, eax                 ; STDOUT = 1
    syscall                      ; Imprimir numero

    dec r8                       ; Disminuir numeros pendientes
    jz _fin                      ; Si imprimimos ambos, finalizar

    pop rax                      ; Recuperar frecuencia maxima
    jmp _preparar                ; Reutilizar el ITOA

_fin:
    push 60
    pop rax                      ; Syscall EXIT

    xor edi, edi                 ; Codigo de salida = 0
    syscall                      ; Finalizar programa