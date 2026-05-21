Algoritmo EJERCICIO9
	//Pedir una frase por consola (texto) y obtener la palabra formada por la primera letra de
	//cada palabra de la frase.
	//Resultado (ejemplo "Hola, soy nuevo en programación"):
	//La nueva palabra es: Hsnep
	
    Definir frase, nuevaPalabra, caracte Como Caracter
    Definir i, longitu Como Entero
    
    nuevaPalabra = ""
    
    Escribir "Ingresar una frase: " Sin Saltar
    Leer frase
    
    longitu = Longitud(frase)
	
    caracte = Subcadena(frase, 0, 0)
    nuevaPalabra = nuevaPalabra + caracte
	

    Para i = 2 Hasta longitu Con Paso 1 Hacer
        
        caracte = Subcadena(frase, i, i)
        
        Si Subcadena(frase, i - 1, i - 1) = " " Entonces
            nuevaPalabra = nuevaPalabra + caracte
        FinSi
        
    FinPara
    
    Escribir "La nueva palabra es: ", nuevaPalabra

FinAlgoritmo

	

