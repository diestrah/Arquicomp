# Ejercicio 16
: Contar elementos pares e impares

## Enunciado

Desarrollar un programa en ensamblador NASM x86-64 que permita determinar la cantidad de números pares e impares de un arreglo de números enteros sin signo de 16 bits (DW).

El programa deberá recorrer el arreglo mediante un puntero, evaluar la paridad de sus elementos e imprimir primero la cantidad de números pares y después la cantidad de números impares, cada uno seguido de un salto de línea.

## Datos del arreglo

```asm
datos dw 300, 68, 1024, 65535, 789
      dw 54, 89, 456, 123, 567
      dw 345, 567, 800, 900, 1000

tamDatos equ $ - datos
tamElemento equ 2
cantDatos equ tamDatos / tamElemento
```

## Ejemplo de ejecución

```bash
$ ./exe_pares_impares
8
7
```

## Restricciones

- No utilizar subrutinas (CALL y RET).
- Recorrer el arreglo una sola vez mediante un puntero.
- Utilizar EQU para determinar el tamaño y la cantidad de elementos.
- No utilizar DIV para determinar la paridad.
- Considerar el cero como número par.
- Considerar que el arreglo contiene al menos un elemento.
- Reutilizar el bloque ITOA para imprimir ambos resultados.
- No modificar el arreglo original.
- Optimizar la cantidad de bytes del ejecutable.

## Observaciones

- Un número es par cuando su bit menos significativo es cero.
- TEST realiza una operación AND sin almacenar el resultado.
- TEST byte [rsi], 1 permite evaluar directamente la paridad del elemento en memoria.
- Gracias al almacenamiento Little Endian, basta con evaluar el primer byte del elemento.
- Si ZF = 1, el número es par.
- Si ZF = 0, el número es impar.
- No es necesario recuperar el elemento completo para determinar su paridad.
- El puntero debe avanzar según el tamaño del elemento, independientemente del tamaño utilizado en TEST.
- Es posible utilizar un único contador de pares y calcular los impares mediante una resta.
- LOOP decrementa RCX y repite el recorrido mientras sea distinto de cero.
- PUSH y POP permiten conservar resultados y cargar constantes pequeñas utilizando menos bytes.
- Se puede reutilizar el
