# Ejercicio 19: Contar apariciones de un número en un arreglo

## Enunciado

Desarrollar un programa en ensamblador NASM x86-64 que reciba como argumento de consola un número entero sin signo y determine cuántas veces aparece dentro de un arreglo de elementos de 16 bits (DW).

El programa deberá recorrer completamente el arreglo mediante un puntero, comparar cada elemento con el número ingresado e incrementar un contador cada vez que encuentre una coincidencia.

Al finalizar el recorrido, deberá imprimir la cantidad total de apariciones en formato decimal, seguida de un salto de línea.

Si el número ingresado no existe dentro del arreglo, deberá imprimir 0.

## Datos del arreglo

```asm
datos dw 300, 68, 1024, 65535, 789
      dw 54, 89, 456, 123, 567
      dw 345, 567, 800, 900, 1000

tamDatos equ $ - datos
tamElemento equ 2
cantDatos equ tamDatos / tamElemento
```

## Ejemplos de ejecución

```bash
$ ./exe_contarApariciones 567
2

$ ./exe_contarApariciones 300
1

$ ./exe_contarApariciones 65535
1

$ ./exe_contarApariciones 200
0
```

## Restricciones

- No utilizar subrutinas (CALL y RET).
- Recibir exactamente un argumento de consola.
- Validar la cantidad de argumentos.
- Finalizar con código de salida 255 si la cantidad de argumentos es incorrecta.
- Considerar argumentos numéricos válidos entre 0 y 65535.
- Implementar ATOI para números de varios dígitos.
- Recorrer completamente el arreglo una sola vez.
- Considerar un arreglo no vacío.
- Utilizar EQU para calcular el tamaño y la cantidad de elementos.
- Comparar directamente con memoria.
- No modificar el arreglo original.
- Realizar una única conversión ITOA.
- Realizar un único WRITE en ejecuciones válidas.
- Optimizar la cantidad de bytes del ejecutable.

## Adaptación según el tipo de dato

| Tipo | Bits | tamElemento | tamDatos (15 elementos) |
|---|---:|---:|---:|
| DB | 8 | 1 | 15 bytes |
| DW | 16 | 2 | 30 bytes |
| DD | 32 | 4 | 60 bytes |
| DQ | 64 | 8 | 120 bytes |

### Comparación directa con memoria

```asm
cmp byte  [rsi], bl       ; DB
cmp word  [rsi], bx       ; DW
cmp dword [rsi], ebx      ; DD
cmp qword [rsi], rbx      ; DQ
```

Para DQ se deberá adaptar el ATOI para trabajar con registros de 64 bits.

Para DB se deberán modificar los valores del arreglo para que no superen 255.

## Observaciones

- [RSP] contiene la cantidad de argumentos.
- [RSP + 16] contiene la dirección del primer argumento ingresado.
- Validar argc evita acceder a argumentos inexistentes.
- CMP permite comparar directamente con memoria sin utilizar MOVZX.
- Si ZF = 1, los elementos son iguales y se incrementa el contador.
- Si ZF = 0, se continúa con el siguiente elemento.
- A diferencia de la búsqueda de un índice, no se debe finalizar anticipadamente al encontrar una coincidencia.
- LOOP decrementa RCX y repite mientras sea distinto de cero.
- El contador de apariciones se inicializa en cero mediante XOR.
- El máximo número de apariciones es igual a cantDatos.
- Para 15 elementos, un buffer de 3 bytes es suficiente.
- El ITOA debe poder convertir correctamente el número cero.
- Los punteros de 32 bits requieren direcciones inferiores a 4 GB.
- SYSCALL modifica RCX y R11, además de devolver el resultado en RAX.

## Compilación y ejecución

```bash
nasm -f elf64 contarApariciones.asm -o contarApariciones.o
ld contarApariciones.o -o exe_contarApariciones
./exe_contarApariciones 567
```

## Verificación del tamaño

```bash
wc -c exe_contarApariciones
```

