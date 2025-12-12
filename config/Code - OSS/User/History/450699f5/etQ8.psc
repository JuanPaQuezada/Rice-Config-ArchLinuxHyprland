Proceso evaluacion_alumno
	Definir cal1, cal2, cal3, promedio Como Real
	Definir minimo_aprobacion Como Entero

	minimo_aprobacion <- 70

	Escribir "Ingrese la primera calificación:"
	Leer cal1

	Escribir "Ingrese la segunda calificación:"
	Leer cal2

	Escribir "Ingrese la tercera calificación:"
	Leer cal3

	promedio <- (cal1 + cal2 + cal3) / 3

	Si promedio >= minimo_aprobacion Entonces
		Escribir "Alumno aprobado con promedio de: ", promedio
	SiNo
		Escribir "Alumno reprobado con promedio de: ", promedio
	FinSi
FinProceso
