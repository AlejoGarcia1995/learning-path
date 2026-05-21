Algoritmo EJERCICIO4
	//Participación en un sorteo. Para participar en un sorteo de Instagram, tienes que 
	//cumplir los siguientes requisitos: tener más de 1000 seguidores, seguir a la cuenta 
	//"sorteo_conquer_blocks" y residir en Francia, Alemania o Italia. 
	//Pedir, como datos, el número de seguidores que tienes (entero), si sigues a la cuenta 
	//"sorteo_conquer_blocks" (lógico) y el país de residencia (texto), y devolver si puedes participar en el sorteo o no (texto). 
	
	Definir seguidores Como Entero
	Definir seguidorDeConquer Como Logico
	Definir pais, respuestaPositiva, respuestaNegativa Como Caracter
	seguidores = 0
	seguidorDeConquer = Falso
	pais = ""
	respuestaPositiva = "Puede participar."
	respuestaNegativa = "No puede participar."
	
	Escribir "Bienvenido al concurso de Conquer-Blocks"
	Escribir "Ahora analizaremos algunos datos para ver si estas apto para poder participar de nuestro sorteo"
	Escribir "Mucha suerte!"
	
	Escribir "Por favor ingresar cuantos seguidores tiene en Instagram: "
	Leer seguidores
	
	Escribir "¿Usted es seguidor de sorteo_conquer_blocks? Verdadero o Falso: "
	Leer seguidorDeConquer
	
	Escribir "¿En que pais vive?"
	Leer pais
	
	Segun pais Hacer
		"francia" O "Francia": si (seguidores > 1000) Y (seguidorDeConquer = Verdadero) Entonces
				Escribir "RESULTADO: ", respuestaPositiva
			SiNo
				Escribir "RESULTADO: ", respuestaNegativa
			FinSi
		"alemania" O "Alemania": si (seguidores > 1000) Y (seguidorDeConquer = Verdadero) Entonces
				Escribir "RESULTADO: ", respuestaPositiva
			SiNo
				Escribir "RESULTADO: ", respuestaNegativa
			FinSi
		"italia" O "Italia": si (seguidores > 1000) Y (seguidorDeConquer = Verdadero) Entonces
				Escribir "RESULTADO: ", respuestaPositiva
			SiNo
				Escribir "RESULTADO: ", respuestaNegativa
			FinSi
		De Otro Modo:
			Escribir "No estas dentro de la lista de paises que pueden participar."
	FinSegun
FinAlgoritmo
