'''Crea una función recursiva llamada numero_triangular que calcule el n-ésimo
número triangular. Un número triangular se obtiene al sumar todos los
números naturales desde 1 hasta n. (n * (n + 1) // 2)'''

def numero_triangular(numero):
    if numero == 1:
        return 1
    else:
        return numero + numero_triangular(numero - 1)
    
def main():
    numero = int(input("Ingrese un numero: "))
    print(f"El {numero}-ésimo numero triangular es: {numero_triangular(numero)}")

if __name__ == "__main__":
    main()
