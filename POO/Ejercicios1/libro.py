class Libro:
    def __init__ (self, titulo, autor, anio):
        self.titulo = titulo
        self.autor = autor
        self.anio = anio
    
# Creacion de objetos libro
libro1 = Libro("Cien Años de Soledad", "Gabriel Garcia Marquez", 1967)
libro2 = Libro("Don Quijote de la Mancha", "Miguel de Cervantes", 1605)
libro3 = Libro("El Principito", "Antoine de Saint-Exupéry", 1943)

# Impresion de los atributos de cada libro
print(f"Titulo: {libro1.titulo}, Autor: {libro1.autor}, Año: {libro1.anio}")
print(f"Titulo: {libro2.titulo}, Autor: {libro2.autor}, Año: {libro2.anio}")
print(f"Titulo: {libro3.titulo}, Autor: {libro3.autor}, Año: {libro3.anio}")