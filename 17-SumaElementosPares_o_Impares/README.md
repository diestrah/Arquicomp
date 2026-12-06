# Ejercicio 17: Sumar solamente los elementos pares de un arreglo
(Se puede modificar para impares tambien)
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

- No utilizar subrutinas (CALL y RET).
- Recorrer el arreglo una sola vez mediante un puntero.
- Utilizar EQU para determinar el tamaño y la cantidad de elementos.
- No utilizar DIV para determinar la paridad.
- Considerar el cero como número par.
- Considerar que el arreglo contiene al menos un elemento.
- Utilizar un acumulador que evite desbordamientos.
- No modificar el contenido del arreglo original.
- Realizar una única conversión ITOA.
- Realizar una única llamada al sistema WRITE.
- Optimizar la cantidad de bytes del ejecutable.
- Finalizar mediante la llamada al sistema EXIT.

## Observaciones

- Cada elemento DW ocupa 2 bytes.
- TEST permite evaluar la paridad sin modificar el elemento original.
- TEST byte [rsi], 1 evalúa directamente el bit menos significativo del elemento en memoria.
- Si ZF = 1, el elemento es par.
- Si ZF = 0, el elemento es impar.
- Gracias al almacenamiento Little Endian, solamente es necesario evaluar el primer byte para determinar la paridad.
- MOVZX permite recuperar el valor completo de 16 bits sin extender el signo.
- Se debe utilizar ADD para acumular los elementos pares, en lugar de INC, que únicamente incrementaría un contador.
- Es posible utilizar un acumulador de 32 bits para este arreglo.
- LOOP decrementa RCX y repite el recorrido mientras sea distinto de cero.
- TEST registro, registro permite verificar si un registro contiene cero utilizando menos bytes que CMP registro, 0.
- PUSH y POP permiten optimizar la carga de constantes pequeñas.
- Los punteros de 32 bits requieren direcciones de memoria inferiores a 4 GB.
- El buffer de 11 bytes permite almacenar hasta 10 dígitos decimales y un salto de línea.
- La conversión ITOA se realiza únicamente después de finalizar el recorrido.

## Compilación y ejecución

```bash
nasm -f elf64 sumar_pares.asm -o sumar_pares.o
ld sumar_pares.o -o exe_sumar_pares
./exe_sumar_pares
```

## Verificación del tamaño del ejecutable

```bash
wc -c exe_sumar_pares
```
