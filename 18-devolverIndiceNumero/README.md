# Ejercicio 14: Buscar un elemento y devolver su índice

## Enunciado

Desarrollar un programa en ensamblador NASM x86-64 que reciba como argumento de consola un número entero sin signo y realice una búsqueda secuencial dentro de un arreglo de elementos de 16 bits (DW).

Si el número se encuentra en el arreglo, el programa deberá imprimir el índice correspondiente a su primera aparición. En caso contrario, deberá imprimir -1.

El índice deberá comenzar desde cero y el resultado deberá imprimirse en formato decimal, seguido de un salto de línea.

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
$ ./exe_devolverIndiceNumero 300
0

$ ./exe_devolverIndiceNumero 65535
3

$ ./exe_devolverIndiceNumero 567
9

$ ./exe_devolverIndiceNumero 1000
14

$ ./exe_devolverIndiceNumero 200
-1
```

## Restricciones

- No utilizar subrutinas (CALL y RET).
- Recibir exactamente un argumento de consola.
- Validar la cantidad de argumentos antes de acceder a ellos.
- Finalizar con código de salida 255 si la cantidad de argumentos es incorrecta.
- Considerar argumentos numéricos válidos entre 0 y 65535.
- Implementar ATOI para números de varios dígitos.
- Realizar una búsqueda secuencial mediante un puntero.
- Utilizar EQU para determinar el tamaño y la cantidad de elementos.
- Devolver únicamente el índice de la primera aparición.
- Finalizar la búsqueda inmediatamente después de encontrar el elemento.
- Considerar un arreglo no vacío.
- No modificar el arreglo original.
- Realizar un único WRITE por ejecución válida.
- Optimizar la cantidad de bytes del ejecutable.

## Adaptación según el tipo de dato

| Tipo |
