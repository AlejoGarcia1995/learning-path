'''Supongamos que estás construyendo un sistema de gestión de empleados
para una empresa. Crea un sistema de clases que maneje la información de
los empleados, incluyendo empleados a tiempo completo y empleados a
tiempo parcial.
- Clase base: `Empleado`
 - Atributos: nombre, apellido, salario base
- Clase derivada: `EmpleadoTiempoCompleto` (hereda de `Empleado`)
 - Atributo adicional: bono anual
- Clase derivada: `EmpleadoTiempoParcial` (hereda de `Empleado`)
 - Atributo adicional: horas trabajadas por semana
Resuelve el problema creando instancias de estas clases y calculando los
salarios totales para diferentes tipos de empleados.'''

class Empleado:
    """Clase base para representar un empleado."""

    def __init__(self, nombre, apellido, salario_base):
        '''Inicializa un empleado con su nombre, apellido y salario base.'''
        self.nombre = nombre
        self.apellido = apellido
        self.salario_base = salario_base

class EmpleadoFullTime(Empleado):
    '''Clase derivada para representar un empleado a tiempo completo.'''

    def __init__(self, nombre, apellido, salario_base, bono_anual):
        '''Inicializa un empleado a tiempo completo con su nombre, apellido, salario base y bono anual.'''

        super().__init__(nombre, apellido, salario_base)
        self.bono_anual = bono_anual

    def calcular_salario_total(self):
        '''Calcula el salario total de un empleado a tiempo completo sumando el salario base y el bono anual.'''
        return self.salario_base + self.bono_anual

class EmpleadoPartTime(Empleado):
    '''Clase derivada para representar un empleado a tiempo parcial.'''

    def __init__(self, nombre, apellido, salario_base, horas_trabajadas):
        '''Inicializa un empleado a tiempo parcial con su nombre, apellido, salario base y horas trabajadas por semana.'''

        super().__init__(nombre, apellido, salario_base)
        self.horas_trabajadas = horas_trabajadas

    def calcular_salario_total(self):
        '''Calcula el salario total de un empleado a tiempo parcial multiplicando el salario base por las horas trabajadas divididas por 40 (asumiendo una semana laboral de 40 horas).'''
        return self.salario_base * (self.horas_trabajadas / 40)

# Crear instancias de empleados a tiempo completo y parcial
empleado1 = EmpleadoFullTime("Juan", "Pérez", 50000, 5000)
empleado2 = EmpleadoFullTime("María", "Gómez", 60000, 6000)
empleado3 = EmpleadoPartTime("Carlos", "López", 20000, 20)
empleado4 = EmpleadoPartTime("Ana", "Martínez", 25000, 25)

# Calcular salarios totales para empleados a tiempo completo y parcial
salario_total_empleado1 = empleado1.calcular_salario_total()
salario_total_empleado2 = empleado2.calcular_salario_total()
salario_total_empleado3 = empleado3.calcular_salario_total()
salario_total_empleado4 = empleado4.calcular_salario_total()

# Mostrar los salarios totales de los empleados a tiempo completo y parcial con sus nombres y apellidos y que tiempo de empleado son
print(f"Empleado: {empleado1.nombre} {empleado1.apellido}, Tipo: Tiempo Completo, Salario Total: ${salario_total_empleado1}")
print(f"Empleado: {empleado2.nombre} {empleado2.apellido}, Tipo: Tiempo Completo, Salario Total: ${salario_total_empleado2}")
print(f"Empleado: {empleado3.nombre} {empleado3.apellido}, Tipo: Tiempo Parcial, Salario Total: ${salario_total_empleado3}")
print(f"Empleado: {empleado4.nombre} {empleado4.apellido}, Tipo : Tiempo Parcial, Salario Total: ${salario_total_empleado4}")
