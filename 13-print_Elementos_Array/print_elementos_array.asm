section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 456, 123, 567
          dw 120

    tamDatos equ $ - datos
    tamElemento equ 2

section .bss
    buffer resb 6

section .text
global _start

_start:
    mov r8, datos                   ;inicio del arreglo
    mov r9, datos                   
    add r9, tamDatos                ;limite del arreglo

_recorrer:
    cmp r8, r9
    je _fin

    movzx rax, word [r8]

_preparar:
    mov rbx, 10

    mov rsi, buffer
    add rsi, 5
    mov byte [rsi], 10
    mov r13, 1

_itoa:
    xor rdx, rdx           ; Limpiar parte alta del dividendo
    div rbx                ; RAX = cociente, RDX = residuo
    add dl, '0'            ; Convertir residuo a caracter ASCII

    dec rsi                ; Retroceder un byte en el buffer
    mov [rsi], dl          ; Almacenar caracter ASCII
    inc r13                ; Incrementar cantidad de bytes

    cmp rax, 0             ; Verificar si quedan digitos
    jne _itoa              ; Continuar mientras el cociente no sea 0

_imprimir:
    mov rax, 1             ; Numero de syscall WRITE
    mov rdi, 1             ; Descriptor de salida estandar (stdout)
                           ; RSI apunta al primer caracter ASCII
    mov rdx, r13           ; Cantidad de bytes que se imprimiran
    syscall                ; Ejecutar WRITE

_avanzar:
    ; Avanzar al siguiente elemento
    add r8, 2
    ; Regresar a _recorrer
    jmp _recorrer

_fin:
    mov rax, 60
    xor rdi, rdi
    syscall
    ; Syscall EXIT