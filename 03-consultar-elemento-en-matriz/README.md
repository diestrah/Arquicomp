# Consular un elemento de una matriz
Desarrolle un programa en assembly para Linux x86-64 que permita consultar un elemento de una matriz de 4 filas y 5 columnas.

La matriz debe estar definida dentro del código con estos valores, todos de 8 bits:
```
12   5  34   8  21
 7  46   3  19  60
25   9  81   4  13
 6  72  15  30   2
```
El ejecutable recibirá dos argumentos: primero el índice de la fila y después el índice de la columna. Los índices empiezan en cero.

El programa debe imprimir el elemento seleccionado como dos cifras decimales, seguido de un salto de línea. Los números de una cifra deben mostrarse con un cero inicial.

Ejemplos:
```
./programa 1 1
46
./programa 0 3
08
./programa 3 4
02
```

Puede asumir que se proporciona la cantidad correcta de argumentos y que los índices son válidos.

Presente un único archivo `.asm`, sin subrutinas y sin utilizar la plantilla Schizone. Explique cómo obtiene la posición del elemento y cómo lo convierte para imprimirlo.