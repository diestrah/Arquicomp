# Contar vocales minusculas 
Desarrolle un programa en assembly para Linux x86-64 que reciba dos argumentos: una palabra y el nombre de un archivo.

El programa debe contar cuántas vocales minúsculas contiene la palabra y agregar esa cantidad al final del archivo, como dos cifras decimales, seguida de un salto de línea.

Solo se consideran vocales los caracteres `a`, `e`, `i`, `o`, `u`. Las vocales mayúsculas no deben contarse.

Si el archivo no existe, debe crearlo. Si existe, debe conservar su contenido anterior. No debe mostrar ningún mensaje en la terminal.


Por ejemplo:
```
./programa arquitectura resultados.txt
./programa ASMbly resultados.txt
./programa murcielago resultados.txt
```

Si el archivo no existía previamente, su contenido final debe ser:
```
06
00
05
```
Puede asumir que la palabra tiene entre 1 y 30 caracteres ASCII, que se proporciona la cantidad correcta de argumentos y que las operaciones de archivo tienen éxito.

Presente un único archivo `.asm`, sin subrutinas y sin utilizar la plantilla Schizone. Use como máximo tres syscalls sin contar `exit`. 