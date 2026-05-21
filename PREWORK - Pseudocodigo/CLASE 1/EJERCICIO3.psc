Algoritmo EJERCICIO3
	
	Definir horas, minutos, contadorMinutos Como Entero
	Definir precioAPagar, precioMinuto, precioTotal, descuento Como Real
	
	horas = 0
	minutos = 0
	contadorMinutos = 0
	precioAPagar = 0
	precioMinuto = 0.2
	precioTotal = 0
	descuento = 0
	
	Escribir "Ingresar horas jugadas: "
	Leer horas
	
	Escribir "Ingresar minutos jugados: "
	Leer minutos
	
	contadorMinutos = (horas * 60) + minutos
	precioTotal = contadorMinutos * precioMinuto
	
	si contadorMinutos > 90 Entonces
		descuento = precioTotal * 0.10
		precioAPagar = precioTotal - descuento
		Escribir " El precio total jugado es de $" precioTotal
		Escribir " Precio a pagar con el descuento del 10% es de $" precioAPagar
	SiNo
		Escribir " El precio total jugado es de $" precioTotal
	FinSi
	
FinAlgoritmo
