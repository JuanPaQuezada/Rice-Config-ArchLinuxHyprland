Proceso factorial_numero
	Definir numero, i, factorial Como Entero
	
	Escribir "Ingrese un número para calcular su factorial:"
	Leer numero
	
	factorial <- 1
	
	Para i <- 1 Hasta numero Con Paso 1 Hacer
		factorial <- factorial * i
	FinPara
	
	Escribir "El factorial de ", numero, " es: ", factorial
FinProceso
