# Ejercicio 21: Calcular el promedio entero de un arreglo

## Enunciado

Desarrollar un programa en ensamblador NASM x86-64 que permita calcular el promedio entero de un arreglo de números enteros sin signo de 16 bits (DW).

El programa deberá recorrer completamente el arreglo mediante un puntero, acumular la suma de todos sus elementos y posteriormente dividir dicha suma entre la cantidad total de elementos.

El resultado deberá imprimirse en formato decimal, seguido de un salto de línea.

Se deberá considerar únicamente la parte entera del promedio, descartando el residuo de la división.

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
$ ./exe_promedio
4841
```

## Resultados intermedios

- Cantidad de elementos: 15.
- Suma total: 72617.
- Cociente: 4841.
- Residuo: 2.
- Promedio entero: 4841.

## Restricciones

- No utilizar subrutinas (CALL y RET).
- Recorrer el arreglo una sola vez mediante un puntero.
- Considerar un arreglo no vacío.
- Utilizar EQU para determinar los tamaños y la cantidad de elementos.
- No modificar el arreglo original.
- Utilizar DIV para calcular el promedio sin signo.
- Descartar la parte fraccionaria.
- Evitar desbordamientos en el acumulador.
- Realizar una única conversión ITOA.
- Realizar una única llamada al sistema WRITE.
- Optimizar la cantidad de bytes del ejecutable.

## Adaptación según el tipo de dato

| Tipo | Bits | tamElemento | tamDatos (15 elementos) | Buffer |
|---|---:|---:|---:|---:|
| DB | 8 | 1 | 15 bytes | 4 bytes |
| DW | 16 | 2 | 30 bytes | 6 bytes |
| DD | 32 | 4 | 60 bytes | 11 bytes |
| DQ | 64 | 8 | 120 bytes | 21 bytes |

### Recuperación de elementos

```asm
movzx edx, byte [rsi]     ; DB
movzx edx, word [rsi]     ; DW
mov edx, dword [rsi]      ; DD
mov rdx, qword [rsi]      ; DQ
```

Para DD se recomienda utilizar un acumulador de 64 bits y DIV RBX para calcular el promedio.

Para DQ se deberá garantizar que la suma no desborde los 64 bits o implementar un acumulador de mayor precisión.

Para DB se deberán utilizar valores que no superen 255.

## Observaciones importantes

### 1. ECX después de LOOP

LOOP decrementa RCX y repite el recorrido mientras sea diferente de cero.

Al finalizar normalmente el recorrido, ECX contiene cero.

Por lo tanto, no se puede utilizar directamente ECX como divisor.

```asm
loop _recorrer

xor edx, edx
div ecx                 ; ERROR: division entre cero
```

Se deberá recuperar la cantidad original de elementos.

```asm
mov ebx, cantDatos
xor edx, edx
div ebx
```

También es posible reutilizar ECX inicializándolo nuevamente.

```asm
mov ecx, cantDatos
xor edx, edx
div ecx
```

### 2. Diferencia entre EQU y los registros

Las constantes definidas mediante EQU se calculan durante el ensamblado y no cambian durante la ejecución.

Aunque ECX llegue a cero, cantDatos seguirá siendo 15.

```asm
mov ebx, cantDatos      ; Correcto
mov ebx, [cantDatos]    ; Incorrecto
```

### 3. Cantidad de bytes y cantidad de elementos

No se deberá utilizar tamDatos como divisor, ya que representa el tamaño total del arreglo en bytes.

- tamDatos = 30 bytes.
- tamElemento = 2 bytes.
- cantDatos = 15 elementos.

El divisor correcto es cantDatos.

### 4. Limpieza de la parte alta del dividendo

Antes de ejecutar DIV EBX, se deberá limpiar EDX.

```asm
xor edx, edx
div ebx
```

DIV EBX divide EDX:EAX entre EBX.

- EAX almacena el cociente.
- EDX almacena el residuo.

No limpiar EDX puede generar resultados incorrectos o una excepción de división.

### 5. Tamaño del acumulador

La suma de los elementos puede superar el tamaño individual de cada elemento.

| Tipo | Acumulador recomendado |
|---|---|
| DB | EAX |
| DW | EAX |
| DD | RAX |
| DQ | RAX si no existe desbordamiento; de lo contrario, 128 bits |

### 6. Observaciones adicionales

- DIV realiza una división sin signo.
- La división entera descarta la parte fraccionaria.
- DIV deja las banderas aritméticas indefinidas.
- El residuo no es necesario para imprimir el promedio entero.
- El ITOA debe poder convertir correctamente el número cero.
- SYSCALL modifica RCX y R11, además de devolver el resultado en RAX.
- Los punteros de 32 bits requieren direcciones inferiores a 4 GB.
- El arreglo debe contener al menos un elemento para evitar una división entre cero.

## Complejidad del algoritmo

- Complejidad temporal: O(n).
- Complejidad espacial auxiliar: O(1).

## Compilación y ejecución

```bash
nasm -f elf64 promedio.asm -o promedio.o
ld promedio.o -o exe_promedio
./exe_promedio
```

## Verificación del tamaño del ejecutable

```bash
wc -c exe_promedio
```

