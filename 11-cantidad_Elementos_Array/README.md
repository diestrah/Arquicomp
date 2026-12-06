# Ejercicio 06 – Cantidad de elementos de un arreglo mediante EQU

**Puntaje propuesto: 5 puntos**

## Enunciado

Desarrollar un programa en lenguaje ensamblador NASM x86-64 que permita determinar e imprimir la cantidad de elementos de un arreglo de números enteros sin signo de 16 bits (`DW`).

La cantidad de elementos deberá calcularse mediante la directiva `EQU`, considerando el tamaño total del arreglo en bytes y el tamaño individual de cada elemento.

El resultado deberá mostrarse en la consola en formato decimal, seguido de un salto de línea.

### Arreglo de datos

```asm
section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 456, 123, 567
          dw 345, 567, 800, 900, 1000
```

### Ejemplo de ejecución

```bash
$ ./exe_cantidad
15
```

## Restricciones

- No se permite el uso de subrutinas (`CALL` y `RET`).
- Se deberá utilizar la directiva `EQU` para determinar la cantidad de elementos.
- No se deberá establecer manualmente la cantidad de elementos del arreglo.
- El programa deberá funcionar correctamente si se agregan o eliminan elementos del arreglo y se vuelve a ensamblar.
- Se deberá implementar la conversión de entero a ASCII (`ITOA`) dentro del programa principal.
- Se deberá utilizar un buffer para almacenar los caracteres que serán impresos.
- Se deberá realizar una única llamada al sistema `WRITE`.
- El programa deberá finalizar correctamente mediante la llamada al sistema `EXIT`.

## Observaciones

- Cada elemento de tipo `DW` ocupa 2 bytes en memoria.
- La expresión `$ - datos` permite obtener el tamaño total del arreglo en bytes cuando se coloca inmediatamente después de este.
- Para determinar la cantidad de elementos, se deberá dividir el tamaño total del arreglo entre el tamaño de cada elemento.
- La directiva `EQU` define una constante durante el ensamblado y no reserva espacio en memoria.
- No es necesario recorrer el arreglo ni recibir argumentos mediante la pila de procesos.
- La cantidad obtenida es un valor numérico, por lo que deberá convertirse a ASCII antes de imprimirse.
- Se deberá considerar el salto de línea dentro de la cantidad de bytes enviados a `WRITE`.
- Se recomienda reservar un buffer de 21 bytes para soportar la representación decimal de cualquier entero de 64 bits sin signo, incluyendo el salto de línea.

## Conceptos evaluados

- Directiva `EQU`.
- Contador de posición `$`.
- Tamaño de los tipos `DB`, `DW`, `DD` y `DQ`.
- Conversión de entero a ASCII (`ITOA`).
- Manejo de punteros y buffers.
- Instrucciones `DIV`, `ADD`, `DEC`, `INC`, `CMP` y `JNE`.
- Llamadas al sistema `WRITE` y `EXIT`.

## Compilación y ejecución

```bash
nasm -f elf64 cantidad_elementos.asm -o cantidad_elementos.o
ld cantidad_elementos.o -o exe_cantidad
./exe_cantidad
```
