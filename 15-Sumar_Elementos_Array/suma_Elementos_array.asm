section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 456, 123, 567
          dw 345, 567, 800, 900, 1000

    tamDatos equ $ - datos       ; Tamaño total: 30 bytes
    tamElemento equ 2           ; Cada DW ocupa 2 bytes

section .bss
    buffer resb 11              ; 10 digitos de 32 bits + LF

section .text
global _start

_start:
    mov esi, datos              ; DM inicial del arreglo
    mov ecx, tamDatos           ; Bytes pendientes por recorrer
    xor eax, eax                ; Inicializar acumulador de suma

_recorrer:
    test ecx, ecx               ; Verificar si ECX es cero
    jz _preparar                ; Si no quedan bytes, salir del bucle

    movzx edx, word [rsi]       ; Recuperar elemento de 16 bits
    add eax, edx                ; Acumular valor en EAX

    add esi, tamElemento        ; Avanzar DM al siguiente elemento
    sub ecx, tamElemento        ; Restar 2 bytes pendientes

    jmp _recorrer               ; Continuar recorriendo el arreglo

_preparar:
    push 10                     ; Colocar el divisor en la pila
    pop rbx                     ; RBX = 10

    mov esi, buffer + 10        ; DM del ultimo byte del buffer
    mov byte [rsi], 10          ; Almacenar salto de linea

    push 1                      ; Colocar el valor 1 en la pila
    pop rcx                     ; Contador de caracteres (incluye LF)

_itoa:
    xor edx, edx                ; Limpiar parte alta del dividendo
    div ebx                     ; EAX = cociente, EDX = residuo

    add dl, '0'                 ; Convertir residuo a ASCII
    dec esi                     ; Retroceder una posicion en el buffer
    mov [rsi], dl               ; Almacenar caracter ASCII

    inc ecx                     ; Incrementar cantidad de caracteres

    test eax, eax               ; Verificar si el cociente es cero
    jnz _itoa                   ; Si quedan digitos, continuar

_imprimir:
    mov edx, ecx                ; Cantidad de bytes por imprimir

    push 1
    pop rax                     ; RAX = 1 (syscall WRITE)

    mov edi, eax                ; RDI = 1 (STDOUT)
                                ; RSI ya contiene la DM del primer digito
    syscall                     ; Imprimir suma en consola

_fin:
    push 60
    pop rax                     ; RAX = 60 (syscall EXIT)

    xor edi, edi                ; Codigo de salida exitoso: 0
    syscall                     ; Finalizar programa