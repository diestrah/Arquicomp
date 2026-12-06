section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 456, 123, 567
          dw 345, 567, 800, 900, 1000

section .bss
    buffer resb 6


section .text
global _start

_start:
    mov r8, [rsp + 16]     ;DM del argumento
    xor r10, r10            ;Acumulador =0
    
_atoi:  ;ASCII -> Entero
    movzx r11, byte[r8]     ;recuperar caracter ASCII de los digitos
    cmp r11, 0              ;verificar fin de cadena
    je _buscarElemento

    sub r11, '0'            ; ASCII -> numero

    imul r10, r10, 10       ; Acumulador * 10
    add  r10, r11           ;sumar nuevo digito

    inc r8                  ;avanzar un byte
    jmp _atoi

_buscarElemento:

    mov r9, datos           ; DM inicial del arreglo
    imul r12, r10,2         ;Calcular desplazamiento
    add r9, r12             ;DM del elemento buscado
    movzx r12, word[r9]     ;Recuperar el numero

    mov rax, r12           ; Numero que vamos a convertir
    mov rbx, 10            ; Divisor

    mov rsi, buffer         ;DM inicial del buffer
    add rsi, 5              ;Apuntar al ultimo byte
    mov byte[rsi], 10       ;Guardar salto de linea
    mov r13, 1              ;Contador de byte seleccionados

_itoa:   ;Entero -> ASCII
    xor rdx, rdx           ; Limpiar parte alta del dividendo
    div rbx                ; Dividir entre 10
    add dl, '0'            ; Convertir residuo a ASCII
    dec rsi                ; Retroceder una posicion
    mov [rsi], dl          ; Guardar caracter en el buffer
    inc r13                ; Incrementar cantidad de bytes

    cmp rax, 0             ;verificar si quedan digitos
    jne _itoa

_imprimir:

    mov rax, 1             ; Syscall WRITE
    mov rdi, 1             ; Terminal
                           ; RSI ya apunta al primer caracter
    mov rdx, r13           ; Cantidad de bytes
    syscall

_fin:

    mov rax, 60            ; Syscall EXIT
    xor rdi, rdi
    syscall
