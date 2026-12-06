# Ejercicio 13 – Impresión de todos los elementos de un arreglo

**Puntaje propuesto: 5 puntos**

## Enunciado

Desarrollar un programa en lenguaje ensamblador NASM x86-64 que permita recorrer e imprimir todos los elementos de un arreglo de números enteros sin signo de 16 bits (`DW`).

El recorrido deberá realizarse mediante un puntero, recuperando el contenido de cada elemento y convirtiéndolo a su representación decimal en ASCII.

Cada elemento deberá imprimirse seguido de un salto de línea. El programa finalizará cuando se hayan recorrido todos los elementos del arreglo.

### Arreglo de datos

```asm
section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 456, 123, 567

    tamDatos equ $ - datos
    tamElemento equ 2
```

### Ejemplo de ejecución

```bash
$ ./exe_imprimir_arreglo
300
68
1024
65535
789
54
89
456
123
567
```

## Restricciones

- No se permite el uso de subrutinas (`CALL` y `RET`).
- Se deberá utilizar la directiva `EQU` para determinar el tamaño total del arreglo.
- El recorrido deberá realizarse mediante un puntero, sin utilizar índices ni multiplicaciones.
- No se permite modificar el contenido original del arreglo.
- Se deberá implementar la conversión de entero a ASCII (`ITOA`) dentro del programa principal.
- Se deberá reutilizar el mismo buffer para la impresión de todos los elementos.
- Se deberá realizar una llamada al sistema `WRITE` por cada elemento del arreglo.
- El programa deberá funcionar correctamente si se agregan o eliminan elementos del arreglo y se vuelve a ensamblar.
- El programa deberá finalizar mediante la llamada al sistema `EXIT`.

## Observaciones

- Cada elemento de tipo `DW` ocupa 2 bytes en memoria.
- La dirección límite se obtiene sumando la dirección inicial del arreglo y su tamaño total en bytes.
- Se deberá verificar la condición de finalización antes de recuperar el contenido de cada elemento.
- Se puede utilizar `MOVZX` para recuperar un elemento de 16 bits sin signo en un registro de 64 bits.
- El máximo valor de un `DW` sin signo es 65535, por lo que un buffer de 6 bytes es suficiente para almacenar sus cinco dígitos y el salto de línea.
- A diferencia del ejercicio anterior, la conversión `ITOA` y la llamada al sistema `WRITE` deberán ejecutarse dentro del recorrido.
- Se deberá reinicializar el puntero del buffer y el contador de bytes antes de convertir cada elemento.
- No es necesario limpiar todo el buffer después de cada impresión, siempre que se envíen correctamente la dirección inicial del resultado y su longitud a `WRITE`.
- Después de ejecutar `WRITE`, se deberá avanzar el puntero del arreglo y continuar con el recorrido.
- La instrucción `SYSCALL` modifica los registros `RCX` y `R11`. Asimismo, `RAX` almacena el valor de retorno de la llamada al sistema.
- Se recomienda conservar los punteros del arreglo en registros como `R8` y `R9`.

## Conceptos evaluados

- Recorrido de arreglos mediante punteros.
- Manejo de direcciones de memoria.
- Directiva `EQU`.
- Recuperación de datos mediante `MOVZX`.
- Conversión de entero a ASCII (`ITOA`).
- Reutilización de buffers.
- Bucles y saltos condicionales.
- Conservación de registros durante llamadas al sistema.
- Llamadas al sistema `WRITE` y `EXIT`.

## Compilación y ejecución

```bash
nasm -f elf64 imprimir_arreglo.asm -o imprimir_arreglo.o
ld imprimir_arreglo.o -o exe_imprimir_arreglo
./exe_imprimir_arreglo
```
