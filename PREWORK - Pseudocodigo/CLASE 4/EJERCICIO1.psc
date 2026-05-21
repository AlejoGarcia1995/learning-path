Algoritmo EJERCICIO1
	//Crear un array de dimensión 5, inicializado con números aleatorios (función azar), del 0
	//al 19. Pedir por consola un valor de 0 a 4, y mostrar el número guardado en esa posición
	//del array (entero). Escribir en consola también el array.
	//Nota: si el número que introduce el usuario es mayor a 4, el programa debería mostrar
	//el array y avisar del error: "La longitud del array es de 0 a 4, por lo que la posición [5] no
	//es válida"
	//Resultado (ejemplo array 2 0 36 15 9 y posición 2):
	//2 0 36 15 9
	//El número del array en la posición [2] es el 36
	
	Definir Vec, i, valorUsuario Como Entero
	Dimensionar Vec[5]
	
	i = 0
	valorUsuario = 0
	
	Para i = 0 Hasta 4 Con Paso 1 Hacer
		Vec[i] = azar(20)
	FinPara
	
	Escribir "ingresar un numero entre 0 y 4: "
	Leer valorUsuario
	
	si (valorUsuario < 0) O (valorUsuario > 4) Entonces
		Escribir "El valor ingresado no es valido."
	SiNo
		Escribir "El valor almacenado en la posicion ", valorUsuario, " en el arreglo es de: ", Vec[valorUsuario]
	FinSi
	
	
FinAlgoritmo
