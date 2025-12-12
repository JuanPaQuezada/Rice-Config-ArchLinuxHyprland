Proceso Rifa_Boletos
    Definir n_boletos, i, suma Como Entero
    Definir premio, ganancia, porcentaje Como Real

    porcentaje <- 0.30
    suma <- 0

    Escribir "Ingrese el número de boletos a imprimir: "
    Leer n_boletos

    Para i <- 1 Hasta n_boletos Con Paso 1 Hacer
        suma <- suma + i
    FinPara

    premio <- suma * porcentaje
    ganancia <- suma - premio

    Escribir "Total recaudado: ", suma
    Escribir "Premio: ", premio
    Escribir "Ganancia: ", ganancia
FinProceso
