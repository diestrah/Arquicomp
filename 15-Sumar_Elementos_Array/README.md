# Ejercicio 15: Sumar todos los elementos de un arreglo

## Enunciado

Desarrollar un programa en ensamblador NASM x86-64 que permita calcular la suma de todos los elementos de un arreglo de números enteros sin signo de 16 bits (DW).

El programa deberá recorrer el arreglo mediante un puntero, recuperar cada elemento, acumular su valor e imprimir la suma total en formato decimal, seguida de un salto de línea.

## Datos del arreglo

```asm
datos dw 300, 68, 1024, 65535, 789
      dw 54, 89, 456, 123, 567
      dw 345, 567, 800, 900, 1000

tamDatos equ $ - datos
tamElemento equ 2
```

## Ejemplo de ejecución

```bash
$ ./exe_sumar
72617
```

## Restricciones

- No utilizar subrutinas (CALL y RET).
- Recorrer el arreglo mediante un puntero.
- Utilizar EQU para determinar el tamaño del arreglo y de sus elementos.
- No establecer manualmente la cantidad de elementos.
- Utilizar un acumulador que soporte la suma total sin desbordamiento.
- Implementar la conversión de entero a ASCII (ITOA).
- Realizar una única llamada al sistema WRITE.
- No modificar el contenido del arreglo original.
- Optimizar la cantidad de bytes del ejecutable.
- Finalizar mediante la llamada al sistema EXIT.

## Observaciones

- Cada elemento DW ocupa 2 bytes.
- El arreglo contiene 15 elementos y ocupa 30 bytes.
- EQU define constantes durante el ensamblado y no reserva memoria.
- Es posible realizar operaciones aritméticas entre constantes EQU sin generar instrucciones adicionales.
- El puntero debe avanzar 2 bytes por cada iteración.
- El contador de bytes pendientes debe disminuir en 2 por cada elemento recorrido.
- MOVZX permite recuperar un elemento de 16 bits sin extender el signo.
- La suma puede superar el límite de 65535, por lo que no debe utilizarse un acumulador de 16 bits.
- Para este arreglo, un acumulador de 32 bits es suficiente.
- TEST registro, registro permite verificar si un registro contiene cero utilizando menos bytes que CMP registro, 0.
- JE y JZ representan la misma condición de salto.
- PUSH inmediato y POP registro pueden reducir el tamaño de determinadas asignaciones de constantes pequeñas.
- Las instrucciones con registros de 32 bits suelen ocupar menos bytes que sus equivalentes de 64 bits.
- Los punteros de 32 bits solamente deben utilizarse cuando las direcciones de memoria caben en dicho
