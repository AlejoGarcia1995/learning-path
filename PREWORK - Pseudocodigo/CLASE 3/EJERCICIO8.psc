Algoritmo EJERCICIO8
	// Juego "Adivina mi número". Pedir al jugador que piense un número (entero) del 1 al
	//10, y dejarle 5 segundos para pensar ("Esperar 5 Segundos"). A partir de ahí, el
	//ordenador tratará de adivinar el número, preguntando al jugador si su número es "X".
	//En caso de que no lo sea, volverá a preguntar por otro número. Tiene 5 intentos para
	//tratar de adivinarlo.
	//Nota: Utilizar las función "azar" para que el ordenador pregunte de forma aleatoria.
	//Recordatorio: el juego acaba cuando el "número es acertado" O "se han hecho 5
	//intentos"
	
	Definir adivinador, contador Como Entero
	Definir chequeo Como Caracter
	chequeo = ""
	adivinador = 0
	contador = 0
	
	Escribir "Pensa en un numero que voy a adivinartelo!"
	
	Esperar 5 Segundos
	
	Repetir
		contador = contador + 1
		adivinador = azar(11)
		Escribir "tu numero es: ", adivinador "? Y/N"
		Leer chequeo
	Hasta Que (contador = 5) o (chequeo = "Y")
	si chequeo = "Y" Entonces
		Escribir "GANEEE!! te lo adivine jeje"
	SiNo
		Escribir "mierda.. estaba dificil che.."
	FinSi
FinAlgoritmo
