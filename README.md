Tarea 1 - Laboratorio de Lenguajes de Programación I (CI-3661)

ANGEL RODRIGUEZ
15-11669

Este proyecto implementa las soluciones a los problemas de la Tarea 1 del laboratorio de Lenguajes de Programación I, usando Haskell.



## Contenido del Proyecto

- `src/Tarea1.hs`  
  Implementación de las funciones de la tarea:

  1. Palíndromo: Determina si una cadena es un palíndromo, ignorando mayúsculas y caracteres no alfabéticos.  
  2. Producto de Elementos Pares: Calcula el producto de los números pares de una lista usando recursión.  
  3. Parseo Condicional con Either: Convierte cadenas a enteros si es posible, devuelve `Left` con la cadena en mayúsculas si no.  
  4. Suma Acumulada Condicional: Suma los números mayores a un umbral usando `foldl`.  
  5. Generación de Coordenadas Impares: Genera todas las coordenadas `(x, y)` cuya suma sea impar.  
  6. Descomposición Segura de Lista: Divide una lista en cabeza y resto usando `Maybe`.

- `src/Main.hs`  
  Ejecutable principal que actualmente solo imprime `"Tarea1 ejecutable"`.

- `test/Test.hs`  
  Pruebas unitarias usando HUnit, cubriendo los seis problemas.

- `package.yaml` y `stack.yaml`  
  Configuración del proyecto para Stack.



## Requisitos

- GHC >= 9.10.3  
- Stack  
- Librería **HUnit** para pruebas unitarias



## Cómo compilar y ejecutar

1. Construir el proyecto:
stack build

2.Ejecutar el ejecutable:
stack run

3. Ejecutar las pruebas unitarias:
stack test



# Notas
Todas las pruebas unitarias definidas en test/Test.hs pasan correctamente.