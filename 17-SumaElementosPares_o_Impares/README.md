# Ejercicio 17: Sumar solamente los elementos pares de un arreglo
(Cambia un argumento en test para que sea impares)
## Enunciado

Desarrollar un programa en ensamblador NASM x86-64 que permita calcular la suma de todos los números pares de un arreglo de números enteros sin signo de 16 bits (DW).

El programa deberá recorrer el arreglo mediante un puntero, determinar la paridad de cada elemento y acumular únicamente aquellos valores que sean pares.

Al finalizar el recorrido, deberá imprimir la suma total en formato decimal, seguida de un salto de línea.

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
$ ./exe_sumar_pares
4602
```

La suma de los elementos pares es:

300 + 68 + 1024 + 54 + 456 + 800 + 900 + 1000 = 4602

## Restricciones

- No utilizar
