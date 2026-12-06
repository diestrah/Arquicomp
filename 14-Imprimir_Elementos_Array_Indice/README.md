# Ejercicio 14 – Impresión de elementos de un arreglo mediante índices seleccionados

**Puntaje propuesto: 5 puntos**

## Enunciado

Desarrollar un programa en lenguaje ensamblador NASM x86-64 que permita recibir una cantidad variable de índices mediante argumentos de consola.

Dado un arreglo de números enteros sin signo de 16 bits (`DW`), el programa deberá recuperar e imprimir los elementos correspondientes a los índices ingresados, respetando el orden de los argumentos.

Cada elemento deberá imprimirse en formato decimal, seguido de un salto de línea.

### Arreglo de datos

```asm
section .data
    datos dw 300, 68, 1024, 65535, 789
          dw 54, 89, 456, 123, 567
          dw 345, 567, 800, 900, 1000

    tamDatos equ $ - datos
    tamElemento equ 2
```

### Ejemplos de ejecución

```bash
$ ./exe_indices 3 0 7 2
65535
300
456
1024
```

```bash
$ ./exe_indices 12 14 1
800
1000
68
```

```bash
$ ./exe_indices 2 2 0
1024
1024
300
```

## Restricciones

- No se permite el uso de subrutinas (`CALL` y `RET`).
- La cantidad de argumentos ingresados deberá ser variable.
- Se deberá recuperar `argc` desde la pila de procesos para determinar la cantidad de índices ingresados.
- Se deberá excluir el nombre del ejecutable del procesamiento.
- Se deberán admitir índices de uno o más dígitos.
- Se deberá implementar la conversión de ASCII a entero (`ATOI`).
- Se deberá calcular el desplazamiento correspondiente a cada índice según el tamaño del tipo de dato.
- Se deberá implementar la conversión de entero a ASCII (`ITOA`).
- Se deberá reutilizar el mismo buffer para todos los elementos.
- Se deberá realizar una llamada al sistema `WRITE` por cada índice procesado.
- Se deberá respetar el orden de los argumentos, incluyendo índices repetidos.
- Se asumirá que los índices ingresados son válidos, entre 0 y 14.
- Si no se ingresan índices, el programa deberá finalizar sin imprimir ningún elemento.
- El programa deberá finalizar mediante la llamada al sistema `EXIT`.

## Observaciones

### Manejo de la pila de procesos

- `[rsp]` contiene la cantidad total de argumentos (`argc`).
- `[rsp + 8]` contiene la dirección de memoria del nombre del ejecutable (`argv[0]`).
- `[rsp + 16]` contiene la dirección de memoria del primer índice ingresado (`argv[1]`).
- Cada puntero almacenado en la pila ocupa 8 bytes.
- La cantidad de índices por procesar se obtiene restando uno a `argc`.

### Desplazamientos en memoria

Es importante diferenciar los tres tipos de desplazamiento utilizados en el programa:

| Estructura | Desplazamiento |
|---|---|
| Caracteres de un argumento | 1 byte |
| Punteros a argumentos en la pila | 8 bytes |
| Elementos del arreglo DW | 2 bytes |

La dirección de memoria de un elemento se obtiene mediante la siguiente expresión:

`DM_elemento = DM_arreglo + indice * tamElemento`

### Conversiones y recorrido

- Los argumentos ingresados por consola son cadenas de caracteres ASCII terminadas en NUL.
- El acumulador del `ATOI` deberá reiniciarse antes de procesar cada argumento.
- Se deberá utilizar `MOVZX` para recuperar los elementos de 16 bits sin signo.
- El buffer de impresión deberá tener una capacidad mínima de 6 bytes: cinco dígitos y un salto de línea.
- El puntero del buffer y el contador de bytes deberán reiniciarse antes de cada conversión `ITOA`.
- Después de imprimir un elemento, se deberá avanzar al siguiente argumento y disminuir la cantidad de argumentos pendientes.
- La instrucción `SYSCALL` modifica los registros `RCX` y `R11`, mientras que `RAX` almacena el valor de retorno de la llamada al sistema.

## Conceptos evaluados

- Manejo de la pila de procesos.
- Recuperación de `argc` y `argv`.
- Recorrido de punteros.
- Conversión ASCII a entero (`ATOI`).
- Acceso a arreglos mediante índices.
- Cálculo de desplazamientos en memoria.
- Conversión de entero a ASCII (`ITOA`).
- Reutilización de buffers.
- Manejo de múltiples bucles.
- Conservación de registros durante llamadas al sistema.
- Llamadas al sistema `WRITE` y `EXIT`.

## Compilación y ejecución

```bash
nasm -f elf64 imprimir_indices.asm -o imprimir_indices.o
ld imprimir_indices.o -o exe_indices
./exe_indices 12 3 7
```
