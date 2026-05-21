import random


class Dado:
    def __init__(self, caras):
        self.caras = caras

    def lanzar(self):

        resultado = random.randint(1, self.caras)
        return resultado


# Creacion de objetos dado
dado1 = Dado(6)

# Lanzamiento del dado
print(f"Resultado del lanzamiento del dado: {dado1.lanzar()}")
