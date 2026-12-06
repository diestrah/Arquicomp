section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 457, 123, 567
          dw 345, 567, 900, 1000

    tamDatos equ $ - datos
    tamElemento equ 2
    cantDatos equ tamDatos / tamElemento

section .bss
    buffer resb 11

section .text
global _start

_start:
    mov esi, datos              ; DM inicial del arreglo
    mov ecx, cantDatos          ; Cantidad de elementos pendientes
    xor eax, eax                ; Contador de numeros pares

_recorrer:
    test byte [rsi], 1          ; Evaluar el bit menos significativo
    jnz _avanzar                ; Si es impar, no incrementar

    inc eax                     ; Incrementar cantidad de pares

_avanzar:
    add esi, tamElemento        ; Avanzar al siguiente elemento
    loop _recorrer              ; Decrementar RCX y repetir si no es 0

_calcular:
    mov ebp, cantDatos          ; Cantidad total de elementos
    sub ebp, eax                ; Impares = total - pares

    push rbp                    ; Guardar cantidad de impares
    push 2
    pop r8                      ; Cantidad de numeros por imprimir

_preparar:
    push 10
    pop rbx                     ; Divisor = 10

    mov esi, buffer + 10        ; DM del ultimo byte del buffer
    mov byte [rsi], 10          ; Almacenar salto de linea

    push 1
    pop rcx                     ; Cantidad de caracteres (incluye LF)

_itoa:
    xor edx, edx                ; Limpiar parte alta del dividendo
    div ebx                     ; EAX = cociente, EDX = residuo

    add dl, '0'                 ; Convertir residuo a ASCII
    dec esi                     ; Retroceder una posicion
    mov [rsi], dl               ; Almacenar caracter ASCII

    inc ecx                     ; Incrementar cantidad de caracteres

    test eax, eax               ; Verificar si quedan digitos
    jnz _itoa                   ; Continuar convirtiendo

_imprimir:
    mov edx, ecx                ; Cantidad de bytes por imprimir

    push 1
    pop rax                     ; Syscall WRITE

    mov edi, eax                ; STDOUT = 1
    syscall                     ; Imprimir numero

    dec r8                      ; Disminuir numeros pendientes
    jz _fin                     ; Si imprimimos ambos, finalizar

    pop rax                     ; Recuperar cantidad de impares
    jmp _preparar               ; Reutilizar el ITOA

_fin:
    push 60
    pop rax                     ; Syscall EXIT

    xor edi, edi                ; Codigo de salida = 0
    syscall                     ; Finalizar programa