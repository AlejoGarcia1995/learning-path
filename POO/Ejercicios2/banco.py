"""Crea una clase "CuentaBancaria" con atributos como número de cuenta y
saldo. Implementa métodos para depositar y retirar dinero, y muestra el
saldo actual."""
import random

# Diccionario que actúa como base de datos externa
base_datos_cuentas = {}

class CuentaBancaria:
    def __init__(self, cuenta, titular, dni, saldo=0):
        self.cuenta = cuenta
        self.titular = titular
        self.dni = dni
        self.saldo = saldo

    def depositar(self, cantidad):
        if cantidad > 0:
            self.saldo += cantidad
            print(f"Depósito exitoso. Nuevo saldo: {self.saldo}")
        else:
            print("Cantidad inválida.")

    def retirar(self, cantidad):
        if 0 < cantidad <= self.saldo:
            self.saldo -= cantidad
            print(f"Retiro exitoso. Saldo restante: {self.saldo}")
        else:
            print("Saldo insuficiente o cantidad inválida.")

    def mostrar_info(self):
        return f"Cuenta: {self.cuenta} | Titular: {self.titular} | Saldo: {self.saldo}"

# --- Lógica del Programa ---
cuenta_activa = None  # Aquí guardaremos el objeto de la cuenta una vez logueado

while True:
    print("\n--- BANCO PYTHON ---")
    if cuenta_activa:
        print(f"Sesión activa: {cuenta_activa.titular}")
    
    print("1. Crear cuenta\n2. Iniciar sesión\n3. Depositar\n4. Retirar\n5. Ver saldo\n6. Verificar cuenta por DNI\n7. Salir")
    opcion = input("Seleccione: ")

    if opcion == "1":
        nombre = input("Nombre: ")
        dni = input("DNI: ")
        nro = random.randint(1000, 9999)
        # Creamos el objeto y lo guardamos en el diccionario
        nueva_cuenta = CuentaBancaria(nro, nombre, dni)
        base_datos_cuentas[nro] = nueva_cuenta
        print(f"Cuenta creada. Su número es: {nro}")

    elif opcion == "2":
        nro = int(input("Ingrese su número de cuenta: "))
        if nro in base_datos_cuentas:
            cuenta_activa = base_datos_cuentas[nro]
            print(f"Bienvenido/a {cuenta_activa.titular}")
        else:
            print("Cuenta no encontrada.")

    elif opcion == "3":
        if cuenta_activa:
            monto = float(input("Monto a depositar: "))
            cuenta_activa.depositar(monto)
        else:
            print("Debe iniciar sesión primero.")

    elif opcion == "4":
        if cuenta_activa:
            monto = float(input("Monto a retirar: "))
            cuenta_activa.retirar(monto)
        else:
            print("Debe iniciar sesión primero.")

    elif opcion == "5":
        if cuenta_activa:
            print(cuenta_activa.mostrar_info())
        else:
            print("Inicie sesión.")


    elif opcion == "6":
        try:
            dni = input("Ingrese el dni de la cuenta a verificar : ")
            for cuenta in base_datos_cuentas.values():
                if cuenta.dni == dni:
                    print(f"Cuenta encontrada: {cuenta.mostrar_info()}")
                    break
            else:
                print("No se encontró una cuenta con ese DNI.")
        except Exception as e:
            print(f"Error al verificar la cuenta: {e}")

    elif opcion == "7":
        print("Gracias por usar el Banco Python. ¡Hasta luego!")
        break

    else:
        print("Opcion no valida o no has creado una cuenta. Por favor, intente de nuevo.")
    
    