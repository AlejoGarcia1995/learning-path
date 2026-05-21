Algoritmo EJERCICIO3
	//Vamos al gimnasio. Un gimnasio tiene las siguientes tarifas: si ELIGES ir de mañanas, 
	//1h cuesta 10 euros, 2h cuestan 20 euros y 3h (o más) cuestan 30 euros; en cambio, si 
	//escoges ir de tardes, 1h cuesta 20 euros, 2h cuestan 30 euros y 3h (o más) cuestan 40 euros. 
	//Pedir en qué momento del día irás, "mañanas" o "tardes" (texto), y el número de horas 
	//que asistirás (entero), y devolver la tarifa correcta (entero).
	
	Definir horas Como Entero
	Definir turno Como Caracter
	horas = 0
	turno = ""
	
	Escribir "¿Que turno elegis? ¿Mañana o tarde?"
	Leer turno
	
	Escribir "y ¿Que cantidad de horas? ¿1, 2 o 3?"
	Leer  horas
	
	Segun turno Hacer
		"Mañana" O "mañana": si horas <= 1 Entonces
				Escribir "La tarifa de ", horas, " hs en el turno ", turno, " es de 10 euros."
			sino
				si horas <= 2 Entonces
					Escribir "La tarifa de ", horas, " hs en el turno ", turno, " es de 20 euros."
				SiNo
					si horas <= 3 Entonces
						Escribir "La tarifa de ", horas, " hs en el turno ", turno, " es de 30 euros."
					FinSi
				FinSi
			FinSi
		"Tarde" O "tarde": si horas <= 1 Entonces
				Escribir "La tarifa de ", horas, " hs en el turno ", turno, " es de 20 euros."
			sino
				si horas <= 2 Entonces
					Escribir "La tarifa de ", horas, " hs en el turno ", turno, " es de 30 euros."
				SiNo
					si horas <= 3 Entonces
						Escribir "La tarifa de ", horas, " hs en el turno ", turno, " es de 40 euros."
					FinSi
				FinSi
			FinSi
		De Otro Modo:
			Escribir "ERROR: Error en la seleccion de turno, turno ingresado: ", turno
	FinSegun
	

FinAlgoritmo
