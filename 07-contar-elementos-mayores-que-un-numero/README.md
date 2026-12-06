# Contar los elementos mayores que un número de un arreglo
Desarrolle un programa en assembly para Linux x86-64 que reciba dos argumentos: un número de dos dígitos y el nombre de un archivo.

El programa debe contar cuántos elementos del siguiente arreglo son estrictamente mayores que el número ingresado:
```
12, 45, 7, 60, 23, 81, 34, 9, 50, 18
```
Todos los elementos deben definirse como datos de **8 bits**.

La cantidad obtenida debe agregarse al final del archivo como dos cifras decimales, seguida de un salto de línea. Si el archivo no existe, debe crearlo; si existe, debe conservar su contenido. No debe imprimir nada en la terminal.

Por ejemplo:
```
./programa 30 resultados.txt
./programa 60 resultados.txt
```
Si el archivo no existía, su contenido final debe ser:
```
05
01
```
Puede asumir que se proporciona la cantidad correcta de argumentos, que el número está entre `00` y `99` y que las operaciones de archivo tienen éxito.

Presente un único archivo `.asm`, sin subrutinas y sin utilizar la plantilla Schizone. Use como máximo tres syscalls sin contar `exit`. 