# Escribir la suma de una matriz en un archivo
Desarrolle un programa en assembly para Linux x86-64 que reciba dos argumentos: el índice de una fila y el nombre de un archivo.

Utilice la siguiente matriz de elementos de **8 bits**:
12   5  34   8  21
 7  16   3  19  40
25   9  11   4  13
 6  22  15  30   2
El programa debe sumar los cinco elementos de la fila seleccionada y **agregar el resultado al final del archivo**, como dos cifras decimales seguidas de un salto de línea.

Si el archivo no existe, debe crearlo. Si existe, debe conservar su contenido anterior. No debe mostrar nada en la terminal.

Por ejemplo, al ejecutar:
```
./programa 0 resultados.txt
./programa 2 resultados.txt
```
Si el archivo no existía previamente, su contenido final debe ser:
```
80
62
```
Puede asumir que los argumentos son válidos, que el índice está entre `0` y `3` y que las operaciones de archivo tienen éxito.

Presente un único archivo `.asm`, sin subrutinas y sin utilizar la plantilla Schizone. Use como máximo tres syscalls sin contar `exit`. 