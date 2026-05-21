"""Imagina que estás desarrollando un sistema de reservas de vuelos para una
aerolínea. Crea un sistema de clases que permita a los usuarios realizar
reservas de vuelos. Aquí tienes una posible estructura:
- Clase base: `Vuelo`
 - Atributos: número de vuelo, origen, destino, capacidad máxima, lista de
pasajeros
 - Métodos: agregar pasajero, verificar disponibilidad de asientos
- Clase derivada: `VueloEspecial` (hereda de `Vuelo`)
 - Atributos adicionales: motivo del vuelo especial (por ejemplo, vacaciones,
trabajo)
Resuelve el problema creando instancias de estas clases y realizando
reservas para diferentes vuelos y tipos de vuelos especiales."""


class Aviones:
    """Clase para representar un avion, con su nombre, modelo y capacidad."""

    def __init__(self, nombre, modelo, capacidad, numero_vuelo):
        """Inicializa un avión con su nombre, modelo y capacidad."""
        self.nombre = nombre
        self.modelo = modelo
        self.capacidad = capacidad
        self.numero_vuelo = numero_vuelo


class Vuelo:
    """Clase base para representar un vuelo."""

    def __init__(self, origen, destino, avion):
        """Inicializa un vuelo con su número, origen, destino, capacidad máxima y una lista vacía de pasajeros."""
        self.numero_vuelo = avion.numero_vuelo
        self.origen = origen
        self.destino = destino
        self.avion = avion
        self.pasajeros = []

    def agregar_pasajero(self, nombre_pasajero):
        """Agrega un pasajero a la lista de pasajeros si hay disponibilidad."""

        if self.verificar_disponibilidad():
            self.pasajeros.append(nombre_pasajero)
            print(f"Pasajero {nombre_pasajero} agregado al vuelo {self.numero_vuelo}.")
        else:
            print(
                f"No hay asientos disponibles en el vuelo {self.numero_vuelo} para agregar a {nombre_pasajero}."
            )

    def verificar_disponibilidad(self):
        """Verifica si hay asientos disponibles en el vuelo."""

        return len(self.pasajeros) < self.avion.capacidad


class VueloEspecial(Vuelo):
    """Clase derivada para representar un vuelo especial."""

    def __init__(self, origen, destino, avion, motivo):
        """Inicializa un vuelo especial con el numero de vuelo, origen, destino, capacidad maxima, lista de pasajeros y motivo del vuelo especial."""
        super().__init__(origen, destino, avion)
        self.motivo = motivo


# Crear instancias de aviones
avion1 = Aviones("Boeing 737", "737-800", 160, "AA123")
avion2 = Aviones("Airbus A320", "A320-200", 150, "BB456")
avion3 = Aviones("Boeing 777", "777-300ER", 396, "CC789")
avion4 = Aviones("Airbus A380", "A380-800", 853, "DD101")
avion5 = Aviones("Boeing 787", "787-9", 296, "EE202")
avion6 = Aviones("Airbus A350", "A350-900", 325, "FF303")

# Crear instancias de vuelos
vuelo1 = Vuelo("Nueva York", "Los Ángeles", avion1)
vuelo2 = Vuelo("Chicago", "Miami", avion2)
vuelo3 = Vuelo("San Francisco", "Seattle", avion3)
vuelo4 = Vuelo("Houston", "Denver", avion4)
vuelo5 = Vuelo("Atlanta", "Orlando", avion5)
vuelo6 = Vuelo("Las Vegas", "Phoenix", avion6)

# Crear instancias de vuelos especiales
vuelo_especial1 = VueloEspecial("Nueva York", "París", avion1, "Vacaciones")
vuelo_especial2 = VueloEspecial("Chicago", "Londres", avion2, "Trabajo")
vuelo_especial3 = VueloEspecial("San Francisco", "Tokio", avion3, "Vacaciones")
vuelo_especial4 = VueloEspecial("Houston", "Sídney", avion4, "Trabajo")
vuelo_especial5 = VueloEspecial("Atlanta", "Roma", avion5, "Vacaciones")
vuelo_especial6 = VueloEspecial("Las Vegas", "Berlín", avion6, "Trabajo")

# Realizar reservas para diferentes vuelos
vuelo1.agregar_pasajero("Alice")
vuelo1.agregar_pasajero("Bob")
vuelo2.agregar_pasajero("Charlie")
vuelo3.agregar_pasajero("David")
vuelo4.agregar_pasajero("Eve")
vuelo5.agregar_pasajero("Frank")
vuelo6.agregar_pasajero("Grace")
vuelo_especial1.agregar_pasajero("Heidi")
vuelo_especial2.agregar_pasajero("Ivan")
vuelo_especial3.agregar_pasajero("Judy")
vuelo_especial4.agregar_pasajero("Karl")
vuelo_especial5.agregar_pasajero("Leo")
vuelo_especial6.agregar_pasajero("Mallory")

# Mostrar información de los vuelos y pasajeros a bordo y asientos disponibles
for vuelo in [vuelo1, vuelo2, vuelo3, vuelo4, vuelo5, vuelo6, vuelo_especial1, vuelo_especial2, vuelo_especial3, vuelo_especial4, vuelo_especial5, vuelo_especial6]:
    print(f"Vuelo {vuelo.numero_vuelo} de {vuelo.origen} a {vuelo.destino}:")
    print(f"Pasajeros a bordo: {', '.join(vuelo.pasajeros)}")
    print(f"Asientos disponibles: {vuelo.avion.capacidad - len(vuelo.pasajeros)}\n")
