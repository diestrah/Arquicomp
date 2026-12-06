section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 456, 123, 567

    tamDatos equ $ - datos  ; Tamanio total del arreglo: 20 bytes
    tamElemento equ 2      ; Cada WORD ocupa 2 bytes

section .bss
    buffer resb 21         ; Maximo 20 digitos + salto de linea

section .text
global _start

_start:

    ; ==========================================
    ; INICIALIZACION DE PUNTEROS Y CONTADOR
    ; ==========================================

    mov r8, datos          ; DM inicial del arreglo (recorre)

    mov r9, datos          ; DM inicial del arreglo
    add r9, tamDatos       ; DM posterior al ultimo elemento (limite)

    xor r10, r10           ; Contador de elementos = 0

_recorrer:

    ; ==========================================
    ; RECORRIDO DEL ARREGLO MEDIANTE PUNTERO
    ; ==========================================

    cmp r8, r9             ; Comparar puntero con direccion limite
    je _preparar           ; Si son iguales, finalizar recorrido

    movzx r11, word [r8]   ; Recuperar contenido del elemento actual

    add r8, tamElemento    ; Avanzar al siguiente elemento
    inc r10                ; Incrementar contador de elementos

    jmp _recorrer          ; Repetir recorrido

_preparar:

    ; ==========================================
    ; PREPARACION PARA LA CONVERSION ITOA
    ; ==========================================

    mov rax, r10           ; Cantidad de elementos recorridos
    mov rbx, 10            ; Divisor para obtener los digitos

    mov rsi, buffer        ; DM inicial del buffer
    add rsi, 20            ; Apuntar al ultimo byte del buffer

    mov byte [rsi], 10     ; Almacenar salto de linea (LF)
    mov r13, 1             ; Contador de bytes (incluye LF)

_itoa:

    ; ==========================================
    ; CONVERSION DE ENTERO A ASCII
    ; ==========================================

    xor rdx, rdx           ; Limpiar parte alta del dividendo
    div rbx                ; RAX = cociente, RDX = residuo

    add dl, '0'            ; Convertir residuo a caracter ASCII

    dec rsi                ; Retroceder un byte en el buffer
    mov [rsi], dl          ; Almacenar caracter ASCII
    inc r13                ; Incrementar cantidad de bytes

    cmp rax, 0             ; Verificar si quedan digitos
    jne _itoa              ; Continuar mientras el cociente no sea 0

_imprimir:

    ; ==========================================
    ; IMPRESION DEL RESULTADO - SYSCALL WRITE
    ; ==========================================

    mov rax, 1             ; Numero de syscall WRITE
    mov rdi, 1             ; Descriptor de salida estandar (stdout)
                           ; RSI apunta al primer caracter ASCII
    mov rdx, r13           ; Cantidad de bytes que se imprimiran

    syscall                ; Ejecutar WRITE

_fin:

    ; ==========================================
    ; FINALIZACION DEL PROGRAMA - SYSCALL EXIT
    ; ==========================================

    mov rax, 60            ; Numero de syscall EXIT
    xor rdi, rdi           ; Codigo de salida = 0
    syscall                ; Finalizar programa