section .data
    datos dw 10, 10, 10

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
    buffer resb 6                ; DB = 4 bytes
                                 ; DW = 6 bytes
                                 ; DD = 11 bytes
                                 ; DQ = 21 bytes

section .text
global _start

_start:
    mov esi, datos               ; DM inicial del arreglo
    mov ecx, cantDatos           ; Cantidad de elementos pendientes
    xor eax, eax                 ; Acumulador de la suma = 0

_recorrer:
    movzx edx, word [rsi]        ; Recuperar elemento del arreglo

                                 ; DB: movzx edx, byte [rsi]
                                 ; DW: movzx edx, word [rsi]
                                 ; DD: mov edx, dword [rsi]
                                 ; DQ: mov rdx, qword [rsi]

    add eax, edx                 ; Acumular elemento
                                 ; Para DD y DQ considerar ADD RAX, RDX
                                 ; Verificar posibles desbordamientos

    add esi, tamElemento         ; Avanzar al siguiente elemento
                                 ; DB = avanzar 1 byte
                                 ; DW = avanzar 2 bytes
                                 ; DD = avanzar 4 bytes
                                 ; DQ = avanzar 8 bytes

    loop _recorrer               ; RCX-- y repetir si RCX != 0

_promedio:
    mov ebx, cantDatos           ; Recuperar cantidad ORIGINAL
                                 ; IMPORTANTE: ECX = 0 despues del LOOP
                                 ; No utilizar DIV ECX directamente
                                 ; No dividir entre tamDatos (bytes)

    xor edx, edx                 ; Limpiar parte alta del dividendo
    div ebx                      ; EAX = promedio entero
                                 ; EDX = residuo de la division
                                 ; Para suma de 64 bits: DIV RBX

_preparar:
    push 10
    pop rbx                      ; Divisor = 10 para el ITOA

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
    syscall                      ; Imprimir promedio entero

_fin:
    push 60
    pop rax                      ; Syscall EXIT

    xor edi, edi                 ; Codigo de salida = 0
    syscall                      ; Finalizar programa