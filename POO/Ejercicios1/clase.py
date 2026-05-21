class Persona:
    def __init__(self, nombre, edad, profesion):
        self.nombre = nombre
        self.edad = edad
        self.profesion = profesion
    def presentacion(self):
        return f"Hola, mi nombre es {self.nombre}, tengo {self.edad} años y soy {self.profesion}."

# Creacion de objetos

persona1 = Persona("Juan", 30, "Ingeniero")
persona2 = Persona("Maria", 25, "Doctora")
persona3 = Persona("Carlos", 40, "Abogado")

# Uso del metodo de presentacion
print(persona1.presentacion())
print(persona2.presentacion())
print(persona3.presentacion())