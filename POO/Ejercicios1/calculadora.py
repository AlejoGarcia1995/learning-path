class Calculadora:
    def suma(self, a, b):
        return a + b
    def resta(self, a, b):
        return a - b
    def multi(self, a, b):
        return a * b
    def div(self, a, b):
        if b != 0:
            return a / b
        else:
            return "Error: Division por cero."
        
# Creacion de objeto calculadora
calc = Calculadora()

# Uso de los metodos de la calculadora
llave = True
while llave:
    print("Seleccione la operacion:")
    print("1. Suma")
    print("2. Resta")
    print("3. Multiplicacion")
    print("4. Division")
    print("5. Salir")
    
    opcion = input("Ingrese el numero de la operacion: ")

    if opcion == '1':
        num1 = float(input("Ingrese el primer numero: "))
        num2 = float(input("Ingrese el segundo numero: "))
        print("---"*10)
        print("Resultado: ", calc.suma(num1, num2))
        print("---"*10)
    elif opcion == '2':
        num1 = float(input("Ingrese el primer numero: "))
        num2 = float(input("Ingrese el segundo numero: "))
        print("---"*10)
        print("Resultado: ", calc.resta(num1, num2))
        print("---"*10)
    elif opcion == '3':
        num1 = float(input("Ingrese el primer numero: "))
        num2 = float(input("Ingrese el segundo numero: "))
        print("---"*10)
        print("Resultado: ", calc.multi(num1, num2))
        print("---"*10)
    elif opcion == '4':
        num1 = float(input("Ingrese el primer numero: "))
        num2 = float(input("Ingrese el segundo numero: "))
        print("---"*10)
        print("Resultado: ", calc.div(num1, num2))
        print("---"*10)
    elif opcion == '5':
        llave = False
        print("Saliendo de la calculadora.")
    else:
        print("Opcion no valida. Por favor, intente de nuevo.")
