# Crear 1-n archivos

Desarrolle un programa en assembly para Linux x86-64 que reciba dos argumentos: una palabra y un número de un dígito entre `1` y `9`.

El programa debe crear tantos archivos como indique el número ingresado. El nombre de cada archivo debe estar formado por la palabra recibida y un sufijo numérico consecutivo, comenzando en `1`.

Por ejemplo:
```
./programa reporte 4
```
Debe crear los archivos:
```
reporte1
reporte2
reporte3
reporte4
```
Los archivos deben estar vacíos. Durante la ejecución no debe mostrarse ningún mensaje en el terminal.

Puede asumir que los argumentos son válidos, que la palabra tiene entre 1 y 30 caracteres y que los archivos no existen previamente.

Presente un único archivo `.asm`, sin subrutinas y sin utilizar la plantilla Schizone. Explique cómo funciona su solución. No hay restricciones de bytes ni de cantidad de syscalls.