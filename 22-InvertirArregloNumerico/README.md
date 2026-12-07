# Ejercicio 22: Imprimir un arreglo en orden inverso

## Enunciado

Desarrollar un programa en ensamblador NASM x86-64 que permita imprimir en orden inverso los elementos de un arreglo de números enteros sin signo de 16 bits (DW).

El programa deberá recorrer el arreglo desde el primer elemento hasta el último, convirtiendo cada número a su representación ASCII y almacenándolo en un buffer desde el final hacia el inicio.

Al finalizar el recorrido, se deberá imprimir todo el contenido generado mediante una única llamada al sistema WRITE.

El arreglo original no deberá ser modificado.

## Datos del arreglo

```asm
datos dw 300, 68, 1024, 65535, 789
      dw 54, 89, 456, 123, 567
      dw 345, 567, 800, 900, 1000

tamDatos equ $ - datos
tamElemento equ 2
cantDatos equ tamDatos / tamElemento

tamNumero equ 6
tamBuffer equ cantDatos * tamNumero
```

## Ejemplo de ejecución

```bash
$ ./exe_invertirArreglo
1000
900
800
567
345
567
123
456
89
54
789
65535
1024
68
300
```

## Restricciones

- No utilizar subrutinas (CALL ni RET).
- Recorrer el arreglo una sola vez.
- Considerar un arreglo no vacío.
- No modificar el arreglo original.
- Construir el buffer desde el final hacia el inicio.
- Utilizar EQU para calcular los tamaños.
- Utilizar LOOP para controlar el recorrido.
- Realizar una única llamada al sistema WRITE.
- Imprimir únicamente los bytes utilizados del buffer.
- Optimizar la cantidad de bytes del ejecutable.

## Registros utilizados

| Registro | Función |
|---|---|
| EDI | Puntero del arreglo original |
| ESI | Puntero del buffer de salida |
| ECX | Cantidad de elementos pendientes |
| EAX | Elemento actual y cociente del ITOA |
| EBX | Divisor igual a 10 |
| EDX | Residuo del ITOA y longitud final |

## Adaptación según el tipo de dato

| Tipo | tamElemento | tamNumero | tamBuffer (15 elementos) |
|---|---:|---:|---:|
| DB | 1 | 4 | 60 bytes |
| DW | 2 | 6 | 90 bytes |
| DD | 4 | 11 | 165 bytes |
| DQ | 8 | 21 | 315 bytes |

### Recuperación de elementos

```asm
movzx eax, byte [rdi]    ; DB
movzx eax, word [rdi]    ; DW
mov eax, dword [rdi]     ; DD
mov rax, qword [rdi]     ; DQ
```

Para DQ también se deberá utilizar DIV RBX y TEST RAX, RAX durante el ITOA.

Para DB se deberán utilizar valores menores o iguales a 255.

## Observaciones importantes

### 1. Inicialización del buffer

```asm
mov esi, buffer + tamBuffer
```

ESI apunta inicialmente a la dirección posterior al último byte reservado.

Por ello, antes de almacenar cualquier carácter, se deberá ejecutar DEC ESI.

### 2. Construcción del buffer

Cada número deberá almacenarse colocando primero el salto de línea y posteriormente sus dígitos mediante el ITOA.

El puntero del arreglo avanza hacia direcciones mayores, mientras que el puntero del buffer retrocede hacia direcciones menores.

### 3. No reiniciar el puntero del buffer

ESI se deberá inicializar una sola vez.

Reiniciar ESI durante cada iteración provocaría que los nuevos números sobrescribieran los anteriormente almacenados.

### 4. Uso de LOOP y ECX

ECX se utiliza exclusivamente como contador de elementos pendientes.

No se deberá incrementar ECX durante el ITOA.

LOOP decrementa RCX y repite el recorrido mientras sea diferente de cero.

Como SYSCALL se ejecuta después de terminar el recorrido, no existe conflicto con la modificación de RCX realizada por SYSCALL.

### 5. Calcular la longitud real de la salida

```asm
mov edx, buffer + tamBuffer
sub edx, esi
```

La cantidad de bytes utilizados se obtiene restando la dirección inicial del contenido generado a la dirección posterior al buffer.

No se necesita un contador adicional de caracteres.

### 6. Diferencia entre invertir e imprimir en orden inverso

Este algoritmo imprime los elementos en orden inverso, pero no modifica el arreglo original.

Si el enunciado solicita invertir físicamente los elementos del arreglo original sin utilizar memoria auxiliar proporcional a su tamaño, se deberá implementar un algoritmo de intercambio mediante dos punteros.

### 7. Observaciones adicionales

- El ITOA debe permitir convertir correctamente el número cero.
- El buffer no requiere terminador NUL para utilizar WRITE.
- Se debe reservar espacio para el máximo número de dígitos de cada elemento, incluyendo el salto de línea.
- Los punteros de 32 bits requieren direcciones inferiores a 4 GB.
- Si el arreglo puede estar vacío, se deberá validar ECX antes de ingresar al recorrido.
- Se utiliza un único WRITE para imprimir todos los elementos.

## Complejidad

- Complejidad temporal: O(n), considerando un tamaño fijo de los elementos.
- Complejidad espacial auxiliar: O(n).
- Cantidad de llamadas WRITE: 1.
- Cantidad total de llamadas al sistema: 2.

## Compilación y ejecución

```bash
nasm -f elf64 invertirArreglo.asm -o invertirArreglo.o
ld invertirArreglo.o -o exe_invertirArreglo
./exe_invertirArreglo
```

## Verificación del tamaño del ejecutable

```bash
wc -c exe_invertirArreglo
```

