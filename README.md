# Física computacional en Fortran

Programas de simulación y análisis numérico hechos en los cursos de Física Computacional de la UAM Iztapalapa.

## Contenido

| Carpeta | Tema | Estado |
|---|---|---|
| `01_integracion_simpson/` | Integración numérica con la regla de Simpson 1/3 | Listo (sin compilar) |
| `02_interpolacion_lagrange/` | Interpolación de Lagrange sobre datos de densidad | Listo (sin compilar) |
| `03_pendulo/` | Periodos de un péndulo simple (datos) | Solo datos |
| `04_densidad_sodio/` | Densidad del sodio líquido contra temperatura (datos) | Solo datos |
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

El programa de Lagrange lee `datos.txt` y escribe los puntos interpolados en `salida3.txt`.

## Notas

- Los programas no se han compilado todavía en un entorno con `gfortran`. Hay que probarlos antes de usarlos en una entrega.
- El programa `LagrangeEX.f90` del curso lee un archivo `datos3.dat` que no está incluido, por eso no se incluye en el repo.
