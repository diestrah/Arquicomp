# Ejercicio 11 – Recorrido de un arreglo mediante punteros

**Puntaje propuesto: 5 puntos**

## Enunciado

Desarrollar un programa en lenguaje ensamblador NASM x86-64 que permita recorrer un arreglo de números enteros sin signo de 16 bits (`DW`) mediante un puntero.

Durante el recorrido, se deberá recuperar el contenido de cada elemento e incrementar un contador. El recorrido finalizará cuando el puntero alcance la dirección de memoria inmediatamente posterior al último elemento del arreglo.

Finalmente, se deberá imprimir la cantidad total de elementos recorridos en formato decimal, seguida de un salto de línea.

### Arreglo de datos

```asm
section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 456, 123, 567
```

### Ejemplo de ejecución

```bash
$ ./exe_recorrer
10
```

## Restricciones

- No se permite el uso de subrutinas (`CALL` y `RET`).
- Se deberá utilizar la directiva `EQU` para determinar el tamaño total del arreglo en bytes.
- El recorrido deberá realizarse mediante un puntero.
- No se permite utilizar índices ni multiplicaciones para desplazarse entre los elementos del arreglo.
- No se permite calcular directamente la cantidad de elementos mediante una división del tamaño total del arreglo.
- Se deberá recuperar el contenido de cada elemento durante el recorrido.
- El programa deberá funcionar si se agregan o eliminan elementos del arreglo y se vuelve a ensamblar.
- Se deberá implementar la conversión de entero a ASCII (`ITOA`) dentro del programa principal.
- Se deberá utilizar un buffer para almacenar el resultado de la conversión.
- Se deberá realizar una única llamada al sistema `WRITE`.
- El programa deberá finalizar mediante la llamada al sistema `EXIT`.

## Observaciones

- Cada dirección de memoria representa un byte.
- Cada elemento de tipo `DW` ocupa 2 bytes en memoria.
- El puntero deberá avanzar según el tamaño del tipo de dato utilizado.
- La dirección límite se obtiene sumando la dirección inicial del arreglo y su tamaño total en bytes.
- La dirección límite no pertenece al arreglo, por lo que no se deberá recuperar su contenido.
- La condición de finalización deberá verificarse antes de acceder al contenido de la memoria.
- Se deberá utilizar `MOVZX` para recuperar los elementos de 16 bits sin signo en registros de mayor tamaño.
- El contador deberá inicializarse en cero e incrementarse por cada elemento recorrido.
- El contador obtenido deberá convertirse a ASCII antes de imprimirse.
- Se deberá considerar el salto de línea dentro de la cantidad de bytes enviados a `WRITE`.

## Desplazamiento según el tipo de dato

| Tipo de dato | Tamaño | Desplazamiento del puntero |
|---|---:|---|
| DB | 1 byte | `add r8, 1` |
| DW | 2 bytes | `add r8, 2` |
| DD | 4 bytes | `add r8, 4` |
| DQ | 8 bytes | `add r8, 8` |

## Conceptos evaluados

- Manejo de punteros y direcciones de memoria.
- Recorrido de arreglos unidimensionales.
- Directiva `EQU`.
- Recuperación de datos mediante `MOVZX`.
- Manejo de contadores.
- Bucles y saltos condicionales.
- Conversión de entero a ASCII (`ITOA`).
- Manejo de buffers.
- Llamadas al sistema `WRITE` y `EXIT`.

## Compilación y ejecución

```bash
nasm -f elf64 recorrer_arreglo.asm -o recorrer_arreglo.o
ld recorrer_arreglo.o -o exe_recorrer
./exe_recorrer
```
