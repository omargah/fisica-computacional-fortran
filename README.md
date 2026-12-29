# Física computacional en Fortran

Programas de simulación y análisis numérico hechos en los cursos de Física Computacional de la UAM Iztapalapa.

*Numerical methods in Fortran (Simpson integration, Lagrange interpolation), written for my computational physics courses.*

## Contenido

| Carpeta | Tema | Estado |
|---|---|---|
| `01_integracion_simpson/` | Integración numérica con la regla de Simpson 1/3 | Listo (compilado y probado) |
| `02_interpolacion_lagrange/` | Interpolación de Lagrange sobre datos de densidad | Listo (compilado y probado) |
| `03_pendulo/` | Estimar g con los periodos de un péndulo simple | Pendiente: solo está el planteamiento |
| `04_densidad_sodio/` | Densidad del sodio líquido contra temperatura | Solo datos |
| `05_cinetica_quimica/` | Cinética de primer orden y reacción en competencia | Pendiente |

## Compilar y correr

Se necesita `gfortran`. Desde la carpeta de cada programa:

```bash
gfortran -o simpson simpson.f95
./simpson
```

Cuando el programa pida el nombre del archivo, escribe `datos_simpson.txt`.

```bash
gfortran -o lagrange lagrange.f95
./lagrange
```

El programa de Lagrange lee `datos.txt` y escribe 300 puntos interpolados en `salida3.txt`. Los puntos van desde el primer hasta el último valor de `x` de los datos, para no extrapolar. Cada punto usa la terna de datos consecutivos más cercana a él.

## Notas

- Los dos programas compilan sin advertencias con `gfortran -Wall -Wextra -std=f2008 -fcheck=all` y se probaron con los datos de la carpeta. El área de Simpson para `datos_simpson.txt` es 8.0627, que coincide con el cálculo independiente en Python.
- El programa `LagrangeEX.f90` del curso lee un archivo `datos3.dat` que no está incluido, por eso no se incluye en el repo.

## Autor

Omar García · [github.com/omargah](https://github.com/omargah)
