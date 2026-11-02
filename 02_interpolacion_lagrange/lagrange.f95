program lagrange_interpolation
    implicit none
    integer :: i, j, k, n
    real, dimension(15) :: x, y
    real, dimension(300) :: xi, yi
    real :: L0, L1, L2

    ! Abrir el archivo de entrada
    open(unit=10, file="datos.txt", status="old", action="read")

    ! Leer los datos desde el archivo
    do i = 1, 15
        read(10, *) x(i), y(i)
    end do

    ! Cerrar el archivo
    close(10)

    ! Generar puntos xi para la interpolación
    do i = 1, 300
        xi(i) = 80 + real(i-1)*1.0  ! Valores entre 94 y el incremento de 1.0
    end do

    ! Realizar interpolación de Lagrange para cada terna de puntos
    do i = 1, 300
        ! Interpolación de Lagrange para la terna de puntos actual
        do j = 1, 12, 3
            ! Calculando los coeficientes de Lagrange
            L0 = ((xi(i) - x(j+1))*(xi(i) - x(j+2))) / ((x(j) - x(j+1))*(x(j) - x(j+2)))
            L1 = ((xi(i) - x(j))*(xi(i) - x(j+2))) / ((x(j+1) - x(j))*(x(j+1) - x(j+2)))
            L2 = ((xi(i) - x(j))*(xi(i) - x(j+1))) / ((x(j+2) - x(j))*(x(j+2) - x(j+1)))

            ! Interpolación de Lagrange
            yi(i) = L0*y(j) + L1*y(j+1) + L2*y(j+2)
        end do
    end do

    ! Mostrar los datos interpolados
    print *, "Datos interpolados:"
    do i = 1, 300
        print *, xi(i), yi(i)
        open(12,file='salida3.txt')
	write(12,*)  xi(i), yi(i)     
    end do
    close(12)

end program lagrange_interpolation