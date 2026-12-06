section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 456, 123, 567
          dw 345, 567, 800, 900, 1000

    ; DB = 1 byte  (8 bits)
    ; DW = 2 bytes (16 bits)
    ; DD = 4 bytes (32 bits)
    ; DQ = 8 bytes (64 bits)

    tamDatos equ $ - datos       ; Tamaño total del arreglo en bytes
                                 ; DB: 15 bytes
                                 ; DW: 30 bytes
                                 ; DD: 60 bytes
                                 ; DQ: 120 bytes

    tamElemento equ 2            ; DB = 1
                                 ; DW = 2
                                 ; DD = 4
                                 ; DQ = 8

    cantDatos equ tamDatos / tamElemento
                                 ; Cantidad de elementos: 15

    noEncontrado db "-1", 10
    lenError equ $ - noEncontrado

section .bss
    buffer resb 3                ; 2 digitos del indice + LF

section .text
global _start

_start:
    mov rsi, [rsp + 16]          ; DM del argumento ingresado
    xor ebx, ebx                 ; Acumulador del ATOI

_atoi:
    movzx edx, byte [rsi]        ; Recuperar caracter ASCII
    test edx, edx                ; Verificar fin de cadena
    jz _prepararBusqueda         ; Si es NULL, terminar ATOI

    sub edx, '0'                 ; Convertir ASCII a entero
    imul ebx, ebx, 10            ; Multiplicar acumulador por 10
    add ebx, edx                 ; Acumular nuevo digito

    inc rsi                      ; Avanzar un byte (ASCII)
    jmp _atoi                    ; Continuar conversion

_prepararBusqueda:
    mov esi, datos               ; DM inicial del arreglo
    mov ecx, cantDatos           ; Cantidad de elementos pendientes

_buscar:
    cmp word [rsi], bx           ; Comparar elemento con valor buscado

                                 ; DB: cmp byte  [rsi], bl
                                 ; DW: cmp word  [rsi], bx
                                 ; DD: cmp dword [rsi], ebx
                                 ; DQ: cmp qword [rsi], rbx
                                 ; Para DQ adaptar tambien el ATOI

    je _encontrado               ; Si son iguales, terminar busqueda

    add esi, tamElemento         ; Avanzar al siguiente elemento
                                 ; DB: avanzar 1 byte
                                 ; DW: avanzar 2 bytes
                                 ; DD: avanzar 4 bytes
                                 ; DQ: avanzar 8 bytes

    loop _buscar                 ; RCX-- y repetir si RCX != 0

_noEncontrado:
    mov esi, noEncontrado        ; DM de la cadena "-1"
    mov edx, lenError            ; Cantidad de bytes por imprimir
    jmp _imprimir                ; No necesita ITOA

_encontrado:
    mov eax, cantDatos           ; Cantidad total de elementos
    sub eax, ecx                 ; Indice = cantDatos - ECX

_preparar:
    push 10
    pop rbx                      ; Divisor = 10

    mov esi, buffer + 2          ; DM del ultimo byte del buffer
    mov byte [rsi], 10           ; Almacenar salto de linea

    push 1
    pop rcx                      ; Contador de caracteres (incluye LF)

_itoa:
    xor edx, edx                 ; Limpiar parte alta del dividendo
    div ebx                      ; EAX = cociente, EDX = residuo

    add dl, '0'                  ; Convertir residuo a ASCII
    dec esi                      ; Retroceder una posicion
    mov [rsi], dl                ; Almacenar digito ASCII

    inc ecx                      ; Incrementar cantidad de caracteres

    test eax, eax                ; Verificar si quedan digitos
    jnz _itoa                    ; Continuar conversion

    mov edx, ecx                 ; Cantidad de bytes por imprimir

_imprimir:
    push 1
    pop rax                      ; Syscall WRITE

    mov edi, eax                 ; STDOUT = 1
    syscall                      ; Imprimir indice o "-1"

_fin:
    push 60
    pop rax                      ; Syscall EXIT

    xor edi, edi                 ; Codigo de salida = 0
    syscall                      ; Finalizar programa