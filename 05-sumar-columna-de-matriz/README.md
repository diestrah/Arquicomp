# Sumar columna en una matriz
Desarrolle un programa en assembly para Linux x86-64 que reciba como único argumento el índice de una columna de la siguiente matriz:
```
12   5  34   8  21
 7  16   3  19  40
25   9  11   4  13
 6  22  15  30   2
```
Todos los elementos deben definirse como datos de 8 bits. La matriz tiene cuatro filas y cinco columnas; los índices empiezan en cero.

El programa debe sumar los cuatro elementos de la columna seleccionada e imprimir el resultado como dos cifras decimales, seguido de un salto de línea. Si el resultado tiene una sola cifra, debe mostrar un cero inicial.

Ejemplos:
```
./programa 0
50
./programa 2
63
./programa 4
76
```
Puede asumir que se proporciona exactamente un argumento y que es un índice válido entre `0` y `4`. Todas las sumas son menores que 100.

Presente un único archivo `.asm`, sin subrutinas y sin utilizar la plantilla Schizone. No debe imprimir mensajes adicionales. 