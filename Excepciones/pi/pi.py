try:
    with open("pi_10000.txt") as pi:
        pi_string = pi.read()
        
except FileNotFoundError:
    print("El archivo no se encuentra")

try:
    anio = int(input("Ingrese tu fecha de cumpleaños para saber si esta en los 10000 decimales de pi: "))
    encuentro = pi_string.find(str(anio))
    if encuentro != -1:
        print(f"Tufecha de cumpleaños se encuentra en el decimal numero {encuentro}")
    else:
        print("Tu fecha de cumpleaños no se encuentra en los 10000 decimales de pi")

except ValueError:
    print("Por favor ingrese un numero valido")