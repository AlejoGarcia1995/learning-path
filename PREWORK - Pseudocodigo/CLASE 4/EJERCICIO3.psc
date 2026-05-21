Algoritmo EJERCICIO3
	//Pedir por consola el tamaño de un array (entero) y crear un array de esa dimensión
	//inicializado con números aleatorios entre 5 y 20 (función azar). Escribir en consola el
	//array, y devolver cuál es la media de todos los números del array (real).
	//Nota: la media será la suma de todos los números del array dividido entre la dimensión
	//Resultado (ejemplo con array de dimensión 4):
	//17 11 5 20
	//La media de los números del array es 13.25

	Definir vec, i, media, arrDimencion, numAzar Como Entero
	Definir sumaMedia Como Real
	
	i = 0
	media = 0
	arrDimencion = 0
	numAzar = 0
	sumaMedia = 0
	
	Escribir "Ingresar dimension del arreglo"
	Leer arrDimencion
	
	Dimensionar vec[arrDimencion]
	
	Para i = 0 Hasta arrDimencion - 1 Con Paso 1 Hacer
		vec[i] = 0
	FinPara
	
	Escribir "Arreglo: "Sin Saltar
	
	Para i = 0 Hasta arrDimencion - 1 Con Paso 1 Hacer
		Repetir
			numAzar = azar(21)
			si (numAzar >= 5) y (numAzar <= 20) Entonces
				vec[i] = numAzar
			FinSi
		Hasta Que vec[i] <> 0
		
		
		Escribir vec[i], " " Sin Saltar
		
		media = vec[i]
		sumaMedia = sumaMedia + media
	FinPara
	
	Escribir " "
	Escribir "La media de los números del array es ", (sumaMedia / arrDimencion)
	
FinAlgoritmo
