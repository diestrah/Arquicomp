# Escribir texto en un archivo
Desarrolle un programa en assembly para Linux x86-64 que reciba como único argumento el nombre de un archivo.

El programa debe agregar al final de dicho archivo el texto “Practica ASM”, seguido de un salto de línea. Si el archivo no existe, debe crearlo. Si ya existe, debe conservar su contenido anterior.

El texto debe estar definido dentro del código y no puede ingresarse como argumento. Durante la ejecución no debe mostrarse ningún mensaje en el terminal.

Por ejemplo:
```
./programa notas.txt
```

Si el archivo no existía, su contenido después de ejecutar el programa será:
```
Practica ASM
```
Al ejecutar nuevamente el mismo comando, su contenido será:
```
Practica ASM
Practica ASM
```
Puede asumir que se proporciona un nombre de archivo válido y la cantidad correcta de argumentos.

Presente su código sin utilizar la plantilla Schizone y explique cómo funciona. En esta primera versión no hay restricciones de tamaño.