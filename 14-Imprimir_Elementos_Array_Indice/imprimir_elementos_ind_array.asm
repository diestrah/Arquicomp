section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 456, 123, 567
          dw 345, 567, 800, 900, 1000

    tamDatos equ $ - datos
    tamElemento equ 2

section .bss
    buffer resb 6

section .text
global _start

_start:

    mov r14, [rsp]          ; r14 = argc(es decir tiene la cantidad de argumentos que se le pasa)
    dec r14                 ; Excluir nombre del ejecutable(le restamos 1 porque ignoramos el ./exe)

    mov r12, rsp            ; DM inicial de la pila
    add r12, 16             ; Posicion de argv[1]

_recorrerArgumentos:

    cmp r14, 0              ; Verificar argumentos pendientes
    je _fin

    mov r8, [r12]           ; DM de la cadena del argumento
    xor r10, r10            ; Reiniciar acumulador del ATOI

_atoi:

    movzx r11, byte[r8]     ; Recuperar caracter ASCII
    cmp r11, 0              ; Verificar fin de cadena
    je _buscarElemento
     
    sub r11,'0'             ; Convertir caracter a numero

    imul r10, r10, 10       ; Acumular indice
    add r10, r11            ; r10 tiene el numero transformado(indice)
    inc r8                  ; Avanzar al siguiente caracter
    jmp _atoi

_buscarElemento:

    mov r9, datos                   ; Recuperar DM inicial del arreglo

    imul r10, r10, tamElemento      ; Calcular desplazamiento del indice
    add r9, r10

    movzx rax, word[r9]                   ; Recuperar elemento en RAX

_preparar:

    mov rbx, 10             ; Preparar divisor y buffer
    mov rsi, buffer         ;DM inicial del buffer
    add rsi,5               
    mov byte[rsi], 10       ; Almacenar salto de linea
    mov r13, 1

_itoa:
    xor rdx,rdx
    div rbx;
    add dl, '0'             ; Convertir entero a ASCII
    dec rsi                 ;retroceder
    mov [rsi], dl       
    inc r13
    cmp rax,0
    jne _itoa

_imprimir:
    mov rax, 1
    mov rdi, 1
    mov rdx, r13
    Syscall

_avanzar:

    add r12, 8              ; Avanzar al siguiente argumento

    dec r14                 ; Disminuir argumentos pendientes

    jmp _recorrerArgumentos ;Regresar a _recorrerArgumentos

_fin:

    mov ax, 60
    xor edi, edi
    Syscall
    ; Syscall EXIT