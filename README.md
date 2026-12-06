# Ejercicios de Assembly — Linux x86-64

Colección de ejercicios de práctica para Arquitectura de Computadoras, escritos en NASM para Linux x86-64.

Se trabajan argumentos de línea de comandos, arreglos, matrices, cadenas y archivos mediante llamadas al sistema (`syscall`). Algunos ejercicios incluyen una versión optimizada para reducir el tamaño del código.

## Requisitos

- Linux x86-64 o WSL con una distribución Linux.
- NASM.
- GNU Binutils: `ld` y `size`.

En Ubuntu o Debian:

```bash
sudo apt update
sudo apt install nasm binutils
```

## Ejercicios

| N.º | Ejercicio |
|---:|---|
| 01 | [Agregar texto al final de un archivo](./01-escribir-texto-en-archivo/) |
| 02 | [Crear archivos con nombres consecutivos](./02-crear-n-archivos/) |
| 03 | [Consultar un elemento de una matriz](./03-consultar-elemento-en-matriz/) |
| 04 | [Sumar los elementos de una fila](./04-sumar-fila-de-matriz/) |
| 05 | [Sumar los elementos de una columna](./05-sumar-columna-de-matriz) |
| 06 | [Guardar la suma de una fila en un archivo](.06/escribir-suma-fila-matriz-en-archivo) |
| 07 | [Contar elementos mayores que un número](./07-contar-elementos-mayores-que-un-numero) |
| 08 | [Invertir una palabra y guardarla en un archivo](./escribir-palabra-invertida) |
| 09 | [Contar vocales minúsculas](./contar-vocales-minusculas) |

Cada carpeta contiene su propio README con el enunciado, las instrucciones de ejecución y ejemplos.

## Ensamblar y ejecutar

Desde la raíz del repositorio, por ejemplo para el ejercicio 01:

```bash
mkdir -p bin

nasm -f elf64 \
  01-escribir-texto-en-archivo/preg_1.asm \
  -o bin/preg_1.o

ld bin/preg_1.o -o bin/ejercicio_01

./bin/ejercicio_01 notas.txt
```

Los archivos indicados mediante rutas relativas se crean en el directorio desde donde se ejecuta el programa.

Los argumentos necesarios varían según el ejercicio. Consulta el README de su carpeta.

## Consultar el código de salida

Inmediatamente después de ejecutar un programa:

```bash
echo $?
```

El código de salida es independiente del texto que el programa pueda imprimir en la terminal.

## Medir el tamaño

Para consultar el tamaño de las secciones:

```bash
size -A bin/preg_1.o
```

Para medir el ejecutable completo:

```bash
wc -c < bin/ejercicio_01
```

El tamaño de las instrucciones no equivale al tamaño total del ejecutable: este también contiene encabezados y otras estructuras.

## Consideraciones

- Los programas utilizan la interfaz de syscalls de Linux x86-64.
- Las condiciones de entrada y las validaciones implementadas se describen en cada ejercicio.
- Algunos programas crean o modifican archivos.
- Las versiones optimizadas deben producir el mismo resultado que las versiones originales.

## Propósito

Material de práctica para comprender las soluciones, modificarlas y experimentar con ellas.
