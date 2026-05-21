Algoritmo Desayuno
	Definir cafe, tostada, zumo Como Real
	Definir totalDesayuno Como Real
	Definir saldo Como Real
	cafe = 0
	tostada = 0
	zumo = 0
	totalDesayuno = 0
	saldo = 10
	//1. Preguntar por el precio del café, de la tostada y del zumo de naranja
	Escribir "Precio del cafe:"
	Leer cafe
	
	Escribir "Precio de la tostada:"
	Leer tostada
	
	Escribir "Precio del zumo:"
	Leer zumo
	
	//2. Hacer la suma para calcular el precio total del desayuno
	totalDesayuno = cafe + tostada + zumo
	//3. Suponiendo que tenemos solo un billete de 10 euros, calcular cuánto nos tienen que
	//devolver
	si totalDesayuno < saldo Entonces
		Escribir "El vuelto del desayuno es de: ", (saldo - totalDesayuno)
		Escribir "El precio  del desayuno es de: " totalDesayuno
	SiNo
		si totalDesayuno = saldo Entonces
			Escribir "No hay vuelto para devolver"
			Escribir "El precio  del desayuno es de: " totalDesayuno
		SiNo
			si totalDesayuno > saldo Entonces
				Escribir "faltaria ", (totalDesayuno - saldo), " para completar el costo del desayuno"
				Escribir "El precio  del desayuno es de: " totalDesayuno
			FinSi
		FinSi
	FinSi
	//--> PISTA: el coste total del desayuno puede ser mayor, igual o menor a 10 euros :-)
	
	//4. Mostrar el precio total del desayuno y la cantidad a devolver
	
FinAlgoritmo
