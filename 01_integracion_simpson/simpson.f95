program Simpson
  implicit none
  
  integer, parameter :: max_points = 1000  ! Máximo número de puntos en el archivo
  real :: x(max_points), y(max_points)     ! Arreglos para almacenar los datos
  real :: area = 0.0                       ! Variable para almacenar el área bajo la curva
  integer :: num_points                    ! Número actual de puntos en el archivo
  integer :: i, io_status
  
  ! Variables para lectura de archivo
  character(100) :: filename
  integer :: unit
  real :: x_val, y_val
  
  ! Solicitar nombre del archivo al usuario
  print *, "Ingrese el nombre del archivo (incluya la extensión .txt):"
  read *, filename
  
  ! Abrir el archivo
  open(newunit=unit, file=trim(filename), status='old', action='read', iostat=io_status)
  
  ! Verificar si se abrió correctamente el archivo
  if (io_status /= 0) then
    print *, "Error al abrir el archivo."
    stop
  end if
  
  ! Leer los datos del archivo
  num_points = 0
  do while (io_status == 0 .and. num_points < max_points)
    read(unit, *, iostat=io_status) x_val, y_val
    if (io_status == 0) then
      num_points = num_points + 1
      x(num_points) = x_val
      y(num_points) = y_val
    end if
  end do
  
  ! Cerrar el archivo
  close(unit)
  
  ! Calcular el área bajo la curva utilizando la regla de Simpson
  area = 0.0
  do i = 1, num_points-2, 2
    area = area + (x(i+2) - x(i)) * (y(i) + 4.0*y(i+1) + y(i+2)) / 6.0
  end do
  
  ! Si el número de intervalos (num_points - 1) es impar, es decir, si num_points es par,
  ! aplicar la regla del trapecio para el último intervalo
  if (mod(num_points, 2) == 0) then
    area = area + (x(num_points) - x(num_points-1)) * (y(num_points-1) + y(num_points)) / 2.0
  end if
  
  ! Imprimir el resultado
  print *, "El área bajo la curva, por Simpson 1/3 es:", area
  
end program Simpson