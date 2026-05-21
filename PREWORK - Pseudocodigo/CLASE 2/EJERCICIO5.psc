Algoritmo EJERCICIO5
	//Pedir dos números (enteros) por pantalla, y pedir ELEGIR entre una operación de 
	//"sumar", "restar", "mul plicar" y "dividir" (texto). Una vez tengamos los datos, realizar 
	//la operación en función de la operación seleccionada (real). 
	//Recordatorio: si se elige "dividir", recordad que no se puede dividir entre 0. 
	//Nota: Hay que tener en cuenta que pueden introducir otra operación que no sea la que 
	//esperamos, a lo que habría que decir: "No es posible realizar la operación solicitada". 
	
	Definir numero1, numero2 Como Entero
	Definir operacion Como Caracter
	Definir resultado Como Real
	
	numero1 = 0
	numero2 = 0
	operacion = ""
	resultado = 0 
	
	Escribir "Introducir primer valor: "
	Leer numero1
	
	Escribir "Introducir segundo valor: "
	Leer numero2
	
	Escribir "Introducir operacion (+, - , /, *): "
	Leer operacion
	
	Segun operacion Hacer
		"+":
			resultado = numero1 + numero2
			Escribir "El resultado es: ", resultado
		"-":
			resultado = numero1 - numero2
			Escribir "El resultado es: ", resultado
		"/":
			si numero2 > 0 Entonces
			resultado = numero1 / numero2
			Escribir "El resultado es: ", resultado
			SiNo
				Escribir "El divisor no puede ser menor o igual a cero"
			FinSi
		
		"*":
			resultado = numero1 * numero2
			Escribir "El resultado es: ", resultado
		De Otro Modo:
			Escribir "No es posible realizar la operación solicitada."
	FinSegun
	
	
FinAlgoritmo
