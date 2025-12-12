Proceso utilidad_trabajador
	Definir salario_mensual, utilidad Como Real
	Definir antiguedad Como Entero

	Escribir "Ingrese el salario mensual del trabajador:"
	Leer salario_mensual

	Escribir "Ingrese la antigüedad en años del trabajador:"
	Leer antiguedad

	Si antiguedad < 1 Entonces
		utilidad <- salario_mensual * 0.05
	SiNo
		Si antiguedad < 2 Entonces
			utilidad <- salario_mensual * 0.07
		SiNo
			Si antiguedad < 5 Entonces
				utilidad <- salario_mensual * 0.10
			SiNo
				Si antiguedad < 10 Entonces
					utilidad <- salario_mensual * 0.15
				SiNo
					utilidad <- salario_mensual * 0.20
				FinSi
			FinSi
		FinSi
	FinSi

	Escribir "La utilidad que recibirá el trabajador es: ", utilidad
FinProceso
