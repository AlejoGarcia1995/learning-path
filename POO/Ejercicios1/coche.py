class Coche:
    def __init__ (self, marca, modelo, anio):
        self.marca = marca
        self.modelo = modelo
        self.anio = anio
        self.encendido = False

    def encender(self):
        self.encendido = True
        return f"El coche {self.marca} {self.modelo} del año {self.anio} está encendido."
    
    def apagar(self):
        self.encendido = False
        return f"El coche {self.marca} {self.modelo} del año {self.anio} está apagado."
    
# Creacion de objetos coche
coche1 = Coche("Toyota", "Corolla", 2020)

# Uso de los metodos encender y apagar
llave = True
while llave:
    accion = input(f"¿Desea encender el {coche1.marca} {coche1.modelo}? (si/no): ")
    if coche1.encendido == False and accion.lower() == "si":
        print("Ya en marcha, ", coche1.encender())
    
    elif coche1.encendido == True and accion.lower() == "no":
        print(coche1.apagar())
        llave = False
        print(f"Saliendo del {coche1.marca} {coche1.modelo} {coche1.anio}.")
    else:
        print("Opcion no valida. Por favor, intente de nuevo.")