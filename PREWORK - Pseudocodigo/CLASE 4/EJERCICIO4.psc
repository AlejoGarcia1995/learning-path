Algoritmo EJERCICIO4
	//Pedir una frase por consola (texto) y una letra (texto). Decir cuántas veces aparece la
	//letra en el texto (entero). En este caso, no vamos a tener en cuenta
	//mayúsculas/minúsculas, de forma que el texto será completamente en minúsculas, al
	//igual que la letra.
	//Resultado (ejemplo "hola, soy nueva"):
	//La letra - a - aparece 2 veces en la frase ? Hola, soy nueva -

	Definir frase, letra, arreglo, letraEvaluada Como Caracter
	definir longCadena, i, contadorLetra Como Entero
	
	contadorLetra = 0
	i = 0
	longCadena = 0
	frase = ""
	letra = ""
	letraEvaluada = ""
	
	Escribir "Ingresar una frase: " Sin Saltar
	Leer frase
	
	longCadena = Longitud(frase)
	
	Dimensionar arreglo[longCadena]

	Para i = 0 Hasta longCadena - 1 Con Paso 1 Hacer
		letra = Subcadena(frase, i, i)
		arreglo[i] = letra
	FinPara
	
	Escribir "Ingresa una letra para contabilizar que cantidad almacena la frase."
	Leer letraEvaluada
	
	Para i = 0 Hasta longCadena -1 Con Paso 1 Hacer
		si arreglo[i] = letraEvaluada Entonces
			contadorLetra = contadorLetra + 1
		FinSi
	FinPara
	
	Escribir "La frase ingresada es: " Sin Saltar
	
	Para i = 0 Hasta longCadena - 1 Con Paso 1 Hacer
		Escribir arreglo[i] Sin Saltar
	FinPara
	
	Escribir ""
	
	Escribir "La cantidad de veces que se repite la letra ", letra, " es de: ", contadorLetra
FinAlgoritmo
