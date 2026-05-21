class Rectangulo:
    def __init__ (self, long, ancho):
        self.long = long
        self.ancho = ancho

    def area(self):
        area = self.long * self.ancho
        return area
    
    def perimetro(self):
        perimetro = 2 * (self.long + self.ancho)
        return perimetro
    
# Creacion de objetos rectangulo
rectangulo1 = Rectangulo(5, 3)
rectangulo2 = Rectangulo(10, 4)
rectangulo3 = Rectangulo(7, 2)

# Impresion del area de cada rectangulo
print(f"Area del rectangulo 1: {rectangulo1.area()}")
print(f"Perimetro del rectangulo 1: {rectangulo1.perimetro()}")
print(f"Area del rectangulo 2: {rectangulo2.area()}")
print(f"Perimetro del rectangulo 2: {rectangulo2.perimetro()}")
print(f"Area del rectangulo 3: {rectangulo3.area()}")
print(f"Perimetro del rectangulo 3: {rectangulo3.perimetro()}")