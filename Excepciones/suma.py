llave = True

while llave:
    try:
        num1 = input("Ingrese el primer numero (o 's' para salir): ")
        if num1 == 's':
            llave = False
        else:
            num1 = int(num1)
        num2 = int(input("Ingrese el segundo numero: "))
        resultado = num1 + num2
        print("El resultado de la suma es ", resultado)
    except ValueError:
        print("Error: Por favor ingrese un numero valido.")