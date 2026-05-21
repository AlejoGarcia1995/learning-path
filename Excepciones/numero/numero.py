import json
llave = True
def guardar_numero():
    try:
        numero = int(input("Ingrese su numero favorito: "))
        json.dump(numero, open("numero.json", "w"))
    except ValueError:
        print("Por favor ingrese un numero valido")

def mostrar_numero():
    try:
        numero = json.load(open("numero.json"))
        print(f"Se cual es tu numero favorito... es {numero}")
    except FileNotFoundError:
        print("No se ha guardado ningun numero favorito, por favor ingrese uno")
        guardar_numero()

while llave:
    accion = input("¿Desea guardar un numero favorito o mostrarlo? (guardar/mostrar/salir): ")
    if accion == "guardar":
        guardar_numero()
    elif accion == "mostrar":
        mostrar_numero()
    elif accion == "salir":
        llave = False
    else:
        print("Opcion no valida, por favor ingrese 'guardar', 'mostrar' o 'salir'")