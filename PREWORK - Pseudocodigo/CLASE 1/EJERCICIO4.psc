Algoritmo EJERCICIO4
	
	Definir prendas, precioPrendas Como Entero
	Definir precioTotal, descuento, precioAPagar Como Real
	
	prendas = 0
	precioPrendas = 10
	precioTotal = 0
	descuento = 0
	precioAPagar = 0
	
	Escribir "Ingresar la cantidad de prendas seleccionadas"
	Leer prendas
	
	si prendas <= 1 Entonces
		precioTotal = precioPrendas * prendas
		descuento = precioTotal * 0.15
		precioAPagar = precioTotal - descuento
		Escribir " El precio total de las prendas es de $" precioTotal
		Escribir " Precio a pagar con el descuento del 15% es de $" precioAPagar
	SiNo
		si prendas <= 3 Y prendas > 1 Entonces
			precioTotal = precioPrendas * prendas
			descuento = precioTotal * 0.25
			precioAPagar = precioTotal - descuento
			Escribir " El precio total de las prendas es de $" precioTotal
			Escribir " Precio a pagar con el descuento del 25% es de $" precioAPagar
		SiNo
			si prendas > 3 Entonces
				precioTotal = precioPrendas * prendas
				descuento = precioTotal * 0.20
				precioAPagar = precioTotal - descuento
				Escribir " El precio total de las prendas es de $" precioTotal
				Escribir " Precio a pagar con el descuento del 20% es de $" precioAPagar
				Escribir " Y como regalo podes adquirir una prenda mas sin cargo"
			FinSi
		FinSi
	FinSi
	
	
FinAlgoritmo
