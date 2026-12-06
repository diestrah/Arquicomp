# Escribir una palabra invertida en una archivo
Desarrolle un programa en assembly para Linux x86-64 que reciba dos argumentos: una palabra y el nombre de un archivo.

El programa debe invertir el orden de los caracteres de la palabra y agregar el resultado al final del archivo, seguido de un salto de línea.

Si el archivo no existe, debe crearlo. Si existe, debe conservar su contenido anterior. No debe mostrar ningún mensaje en la terminal.

Por ejemplo:
```
./programa arquitectura resultados.txt
./programa assembly resultados.txt
```
Si el archivo no existía previamente, su contenido final debe ser:
```
arutcetiuqra
ylbmessa
```
Puede asumir que la palabra tiene entre 1 y 30 caracteres ASCII, que se proporciona la cantidad correcta de argumentos y que las operaciones de archivo tienen éxito.

Presente un único archivo `.asm`, sin subrutinas y sin utilizar la plantilla Schizone. Use como máximo tres syscalls sin contar `exit`.