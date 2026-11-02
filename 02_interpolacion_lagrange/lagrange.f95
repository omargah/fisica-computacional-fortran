program lagrange_interpolation
    implicit none
    integer :: i, j, jbest
    real, dimension(15) :: x, y
    real, dimension(300) :: xi, yi
    real :: L0, L1, L2, d, dbest

    ! Abrir el archivo de entrada
    open(unit=10, file="datos.txt", status="old", action="read")

    ! Leer los datos desde el archivo
    do i = 1, 15
        read(10, *) x(i), y(i)
    end do

    ! Cerrar el archivo
    close(10)

    ! Generar 300 puntos xi equiespaciados dentro del rango de los datos
    ! (interpolar fuera de [x(1), x(15)] es extrapolación y no es confiable)
    do i = 1, 300
        xi(i) = x(1) + real(i-1)*(x(15) - x(1))/299.0
    end do

    ! Para cada xi, elegir la terna de puntos consecutivos (inicio j = 1, 4, 7, 10, 13)
    ! cuyo punto central esté más cerca de xi, e interpolar con esa terna
    do i = 1, 300
        jbest = 1
        dbest = huge(dbest)
        do j = 1, 13, 3
            d = abs(xi(i) - x(j+1))
            if (d < dbest) then
                dbest = d
                jbest = j
            end if
        end do

        j = jbest
        ! Coeficientes de Lagrange de la terna elegida
        L0 = ((xi(i) - x(j+1))*(xi(i) - x(j+2))) / ((x(j) - x(j+1))*(x(j) - x(j+2)))
        L1 = ((xi(i) - x(j))*(xi(i) - x(j+2))) / ((x(j+1) - x(j))*(x(j+1) - x(j+2)))
        L2 = ((xi(i) - x(j))*(xi(i) - x(j+1))) / ((x(j+2) - x(j))*(x(j+2) - x(j+1)))

        yi(i) = L0*y(j) + L1*y(j+1) + L2*y(j+2)
    end do

    ! Mostrar los datos interpolados y guardarlos en salida3.txt
    open(unit=12, file="salida3.txt", status="replace", action="write")
    print *, "Datos interpolados:"
    do i = 1, 300
        print *, xi(i), yi(i)
        write(12,*) xi(i), yi(i)
    end do
    close(12)

end program lagrange_interpolation