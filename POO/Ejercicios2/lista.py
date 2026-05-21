"""Crea una clase "ListaTareas" que contenga una lista 
de tareas pendientes.
Implementa métodos para agregar una tarea, marcar 
una tarea como completada y mostrar todas las tareas"""

class ListaTareas:
    def __init__(self):
        self.tareas = []

    def agregarTarea(self, tarea):
        self.tareas.append({"tarea": tarea, "completada": False})
    
    def marcarCompletada(self, tarea):
        for t in self.tareas:
            if t["tarea"] == tarea:
                t["completada"] = True
                print(f"Tarea '{tarea}' marcada como completada.")
                return
        print(f"Tarea '{tarea}' no encontrada.")

    def mostrarTareas(self):
        print("Lista de Tareas: ")
        for t in self.tareas:
            estado = "Completada" if t["completada"] else "Pendiente"
            print(f"- {t['tarea']} [{estado}]")

# Ejemplo de uso
lista = ListaTareas()
lista.agregarTarea("Comprar leche")
lista.agregarTarea("Lavar el coche")
lista.mostrarTareas()
lista.marcarCompletada("Comprar leche")
lista.mostrarTareas()