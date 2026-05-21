Algoritmo EJERCICIO7
	//Pedir una frase por consola (texto) y contar el número de vocales y consonantes que
	//tiene la frase (enteros). No vamos a tener en cuenta los acentos, símbolos, ni las
	//mayúsculas y minúsculas (el texto será en minúsculas).
	//Resultado (ejemplo "soy nuevo en conquerblocks"):
	//La frase - Hola, soy nuevo - tiene 6 vocales y 6 consonantes
	
	Definir frase, arreglo, letra Como Caracter
	Definir longCadena, vocal, consonante, i Como Entero 
	
	frase = ""
	letra = ""
	longCadena = 0
	vocal = 0
	consonante = 0
	i = 0
	
	Escribir "Ingresar frase: "
	Leer frase
	
	longCadena = Longitud(frase)
	
	Dimensionar arreglo[longCadena]
	
	Para i = 0 Hasta longCadena - 1 Con Paso 1 Hacer
		letra = Subcadena(frase, i, i)
		arreglo[i] = letra
		
		si (arreglo[i] = "a") O (arreglo[i] = "e") O (arreglo[i] = "i") O (arreglo[i] = "o") O (arreglo[i] = "u") Entonces
			vocal = vocal + 1 
		SiNo
			si arreglo[i] <> " " Entonces
				consonante = consonante + 1
			FinSi
		FinSi
		
		Escribir arreglo[i] Sin Saltar
	FinPara
	
	Escribir ""
	Escribir "La cantidad de vocales es de ", vocal, " y la cantidad de consonantes es de ", consonante
FinAlgoritmo
