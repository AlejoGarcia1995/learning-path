Algoritmo EJERCICIO2
	Definir numero1, numero2 Como Entero
	Definir resultado Como Real
	
	numero1 = 0
	numero2 = 0
	resultado  = 0
	
	Escribir "Ingresar dividendo: "
	Leer numero1
	
	Escribir "Ingresar divisor: "
	Leer numero2
	
	si numero2 > 0 Entonces
		
		resultado = numero1 / numero2
		Escribir "El cociente de la divicion es de: " resultado
		
	sino
		
		Escribir "ERROR: no se puede dividir por cero o valores negativos."
		
	FinSi
	
FinAlgoritmo
