try:
    with open("food.txt") as comida:
        alimentos = comida.read()
        
except FileNotFoundError:
    print("El archivo no se encuentra")

llave = True
while llave:
        palabra = input("ingrese una palabra para buscar cuantas veces se repite o salir: ")
        if palabra == "salir":
            llave = False
        else:
            contador = alimentos.count(palabra)
            print(f"La palabra {palabra} se repite {contador} veces")
    
