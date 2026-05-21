Algoritmo EJERCICIO7
	//Juego "Piedra, Papel, Tijera". Vamos a enfrentarnos contra el ordenador en el juego de
	//piedra, papel o tijera. Reglas:
	//- Piedra gana a Tijera y pierde con Papel
	//- Papel gana a Piedra y pierde con Tijera
	//- Tijera gana a Papel y pierde con Piedra
	//Pedir al jugador que escoja entre "Piedra | Papel | Tijera" (texto); el ordenador hará su
	//elección al azar. Y se comparan las dos elecciones para ver quién gana. Al terminar una
	//partida, se pedirá si se quiere jugar de nuevo (texto) y, en caso afirmativo, se reinicia el
	//juego (sin que acabe el programa).
	//Recordatorio: hay que controlar que el jugador introduzca una de las 3 opciones
	//(Piedra | Papel | Tijera), y no otra.
	//Pista: la función "azar(3)" devuelve un número al azar entre 0, 1 y 2. Cada una de estas
	//opciones podríamos asociarla a "piedra", "papel" o "tijera": "Si numAzar = 0 Entonces
	//ordenador = "Piedra" SiNo ?"
	
	Definir piedra, papel, tijera, usuarioETrans, eleccionCompu Como Entero
	Definir usuarioEleccion, otraVez, sistemaEleccion Como Caracter
	
	piedra = 0
	papel = 1
	tijera = 2
	usuarioETrans = 0
	usuarioEleccion = ""
	otraVez = ""
	eleccionCompu = 0
	sistemaEleccion = ""
	
	Escribir "Juguemos un rato :D"
	Escribir "PIEDRA.. PAPEL.. O TIJERA!!"
	Leer usuarioEleccion
	
	Repetir
		eleccionCompu = Azar(3)
		si eleccionCompu = 0 Entonces
			sistemaEleccion = "PIEDRA"
		SiNo
			si eleccionCompu = 1 Entonces
				sistemaEleccion = "PAPEL"
			SiNo
				si eleccionCompu = 2 Entonces
					sistemaEleccion = "TIJERA"
				FinSi
			FinSi
		FinSi
		
		si (usuarioEleccion = "piedra") o (usuarioEleccion = "PIEDRA") o (usuarioEleccion = "Piedra") Entonces
			usuarioETrans = piedra
		SiNo
			si (usuarioEleccion = "papel") o (usuarioEleccion = "PAPEL") o (usuarioEleccion = "Papel") Entonces
				usuarioETrans = papel
			SiNo
				si (usuarioEleccion = "tijera") o (usuarioEleccion = "TIJERA") o (usuarioEleccion = "Tijera") Entonces
					usuarioETrans = tijera
				SiNo
					Escribir "tenes que elejir PIEDRA, PAPEL O TIJERA, no es la version de Sheldon!"
					Leer usuarioEleccion
				FinSi
			FinSi
		FinSi
		
		Segun eleccionCompu Hacer
			0: si usuarioETrans = 0 Entonces
					Escribir "EMPATEEEE!"
					Escribir "Eleccion del usuario: ", usuarioEleccion
					Escribir "Eleccion del sistema: ", sistemaEleccion 
					Escribir "Jugar de nuevo? Y/N"
					Leer otraVez
				SiNo
					si usuarioETrans = 1 Entonces
						Escribir "GANASTEEE!"
						Escribir "Eleccion del usuario: ", usuarioEleccion
						Escribir "Eleccion del sistema: ", sistemaEleccion 
						Escribir "Jugar de nuevo? Y/N"
						Leer otraVez
					SiNo
						si usuarioETrans = 2 Entonces
							Escribir "PERDISTEEE!"
							Escribir "Eleccion del usuario: ", usuarioEleccion
							Escribir "Eleccion del sistema: ", sistemaEleccion 
							Escribir "Jugar de nuevo? Y/N"
							Leer otraVez
						FinSi
					FinSi
				FinSi
				1: si usuarioETrans = 0 Entonces
						Escribir "PERDISTEEE!"
						Escribir "Eleccion del usuario: ", usuarioEleccion
						Escribir "Eleccion del sistema: ", sistemaEleccion 
						Escribir "Jugar de nuevo? Y/N"
						Leer otraVez
					SiNo
						si usuarioETrans = 1 Entonces
							Escribir "EMPATEEE!"
							Escribir "Eleccion del usuario: ", usuarioEleccion
							Escribir "Eleccion del sistema: ", sistemaEleccion 
							Escribir "Jugar de nuevo? Y/N"
							Leer otraVez
						SiNo
							si usuarioETrans = 2 Entonces
								Escribir "GANASTEEE!"
								Escribir "Eleccion del usuario: ", usuarioEleccion
								Escribir "Eleccion del sistema: ", sistemaEleccion 
								Escribir "Jugar de nuevo? Y/N"
								Leer otraVez
							FinSi
						FinSi
					FinSi
					2: si usuarioETrans = 0 Entonces
							Escribir "GANASTEEE!"
							Escribir "Eleccion del usuario: ", usuarioEleccion
							Escribir "Eleccion del sistema: ", sistemaEleccion 
							Escribir "Jugar de nuevo? Y/N"
							Leer otraVez
						SiNo
							si usuarioETrans = 1 Entonces
								Escribir "PERDISTEEE!"
								Escribir "Eleccion del usuario: ", usuarioEleccion
								Escribir "Eleccion del sistema: ", sistemaEleccion 
								Escribir "Jugar de nuevo? Y/N"
								Leer otraVez
							SiNo
								si usuarioETrans = 2 Entonces
									Escribir "EMPATASTEEE!"
									Escribir "Eleccion del usuario: ", usuarioEleccion
									Escribir "Eleccion del sistema: ", sistemaEleccion 
									Escribir "Jugar de nuevo? Y/N"
									Leer otraVez
								FinSi
							FinSi
						FinSi
				FinSegun
				si otraVez = "Y" Entonces
					Escribir "tenes que elejir PIEDRA, PAPEL O TIJERA!"
					Leer usuarioEleccion
				FinSi

	Hasta Que otraVez = "N"
	Escribir "Espero que te hayas divertido! :D chaaauuu!!!"
FinAlgoritmo
