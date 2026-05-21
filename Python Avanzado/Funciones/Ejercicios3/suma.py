'''Crea una función recursiva llamada suma_lista que calcule la suma de todos
los elementos de una lista de enteros. Puedes asumir que la lista no está
vacía.'''

def suma_lista(lista):
    if len(lista) == 1:
        return lista[0]
    else:
        return lista[0] + suma_lista(lista[1:])
    
def main():
    numeros = [int(x) for x in input("Introduce una lista de numeros separados por espacios: ").split()]
    print(f"La suma de los numeros es: {suma_lista(numeros)}")

if __name__ == "__main__":
    main()