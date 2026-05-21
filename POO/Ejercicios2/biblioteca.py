"""Crea un sistema de gestión de una biblioteca utilizando clases en Python.
Debes implementar las siguientes clases:
1. “Libro”: Representa un libro con atributos como título, autor y número de
ejemplares disponibles.
2. “Usuario”: Representa a un usuario de la biblioteca con atributos como
nombre, número de identificación y lista de libros prestados.
3. “Biblioteca”: Representa la biblioteca en sí, con métodos para agregar
libros, prestar libros a usuarios, devolver libros y mostrar el inventario."""


class Libro:
    """Representa un libro con atributos como título, autor y número de ejemplares disponibles."""

def __init__(self, titulo, autor, ejemplares):
        """Inicializa un libro con su título, autor y número de ejemplares disponibles."""
        self.titulo = titulo
        self.autor = autor
        self.ejemplares = ejemplares


class Usuario:
    """Representa a un usuario de la biblioteca con atributos como nombre, número de identificación y lista de libros prestados."""

    def __init__(self, nombre, identificacion, libros=None):
        """Inicializa un usuario con su nombre, identificación y lista de libros prestados."""
        self.nombre = nombre
        self.identificacion = identificacion
        self.libros = libros if libros is not None else []


class Biblioteca:
    """Representa la biblioteca en sí, con métodos para agregar libros, prestar libros a usuarios, devolver libros y mostrar el inventario."""

    def __init__(self):
        """Inicializa la biblioteca con listas vacías de libros y usuarios."""
        self.libros = []
        self.usuarios = []

    def agregar(self, libro):
        """Agrega un libro a la biblioteca."""
        self.libros.append(libro)

    def prestar(self, titulo_libro, id_usuario):
        """Presta un libro a un usuario si hay ejemplares disponibles."""
        libro = next(
            (libro for libro in self.libros if libro.titulo == titulo_libro), None
        )
        usuario = next(
            (
                usuario
                for usuario in self.usuarios
                if usuario.identificacion == id_usuario
            ),
            None,
        )

        if libro and usuario and libro.ejemplares > 0:
            usuario.libros.append(libro)
            libro.ejemplares -= 1
            print(f"Libro '{libro.titulo}' prestado a {usuario.nombre}.")
        else:
            print(
                "No se pudo prestar el libro. Verifique el titulo, si hay ejemplares disponibles y la identificacion del usuario."
            )

    def devolver(self, titulo_libro, id_usuario):
        """Devuelve un libro prestado por un usuario."""
        usuario = next(
            (
                usuario
                for usuario in self.usuarios
                if usuario.identificacion == id_usuario
            ),
            None,
        )

        if usuario:
            libro = next(
                (libro for libro in usuario.libros if libro.titulo == titulo_libro),
                None,
            )

            if libro:
                usuario.libros.remove(libro)
                libro.ejemplares += 1
                print(f"Libro '{libro.titulo}' devuelto por {usuario.nombre}.")
            else:
                print("El usuario no tiene ese libro prestado.")
        else:
            print("Usuario no encontrado.")

    def mostrar_inventario(self):
        """Muestra el inventario de libros disponibles en la biblioteca."""
        print("Inventario de la Biblioteca: ")
        for libro in self.libros:
            print(
                f"Titulo: {libro.titulo}, Autor: {libro.autor}, Ejemplares disponibles: {libro.ejemplares}"
            )

    # Interfaz administrador
    def agregar_usuario(self, usuario):
        """Agrega un usuario a la biblioteca."""
        self.usuarios.append(usuario)

    # Menu solo para admin para agregar libros y usuarios
    def menuAdmin(self):
        """Muestra el menú de opciones para el administrador."""
        while True:
            print("\nMenu Administrador:")
            print("1. Agregar Libro")
            print("2. Agregar Usuario")
            print("3. Mostrar Inventario")
            print("4. Salir")

            opcion = input("Seleccione una opción: ")

            if opcion == "1":
                titulo = input("Ingrese el título del libro: ")
                autor = input("Ingrese el autor del libro: ")
                ejemplares = int(input("Ingrese el número de ejemplares disponibles: "))
                libro = Libro(titulo, autor, ejemplares)
                self.agregar(libro)
                print(f"Libro '{titulo}' agregado a la biblioteca.")
            elif opcion == "2":
                nombre = input("Ingrese el nombre del usuario: ")
                identificacion = input("Ingrese la identificación del usuario: ")
                usuario = Usuario(nombre, identificacion)
                self.agregar_usuario(usuario)
                print(f"Usuario '{nombre}' agregado a la biblioteca.")
            elif opcion == "3":
                self.mostrar_inventario()
            elif opcion == "4":
                print("Saliendo del menú administrador.")
                break
            else:
                print("Opción no válida. Por favor, seleccione una opción del menú.")


# Interfaz usuario

biblioteca = Biblioteca()


def menuUsuario():
    """Muestra el menú de opciones para el usuario."""
    while True:
        print("\nMenu Usuario:")
        print("1. Mostrar Inventario")
        print("2. Prestar Libro")
        print("3. Devolver Libro")
        print("4. Salir")

        opcion = input("Seleccione una opción: ")

        if opcion == "1":
            biblioteca.mostrar_inventario()
        elif opcion == "2":
            titulo = input("Ingrese el título del libro: ")
            id_usuario = input("Ingrese la identificación del usuario: ").title()
            biblioteca.prestar(titulo, id_usuario)
        elif opcion == "3":
            titulo = input("Ingrese el título del libro: ")
            id_usuario = input("Ingrese la identificación del usuario: ").title()
            biblioteca.devolver(titulo, id_usuario)
        elif opcion == "4":
            print("Saliendo del menú usuario.")
            break
        else:
            print("Opción no válida. Por favor, seleccione una opción del menú.")


# inicio de sesion para identificar si es admin o usuario
def inicioSesion():
    """Inicia sesión para identificar si el usuario es administrador o usuario."""
    while True:
        print("\nBienvenido a la Biblioteca")
        print("1. Iniciar sesión como Administrador")
        print("2. Iniciar sesión como Usuario")
        print("3. Salir")

        opcion = input("Seleccione una opción: ")

        if opcion == "1":
            # Validar credenciales de admin
            usuario_admin = input("Ingrese el nombre de usuario: ")
            contrasena_admin = input("Ingrese la contraseña: ")
            if usuario_admin == "admin" and contrasena_admin == "admin123":
                biblioteca.menuAdmin()
            else:
                print("Credenciales incorrectas. Intente nuevamente.")
        elif opcion == "2":
            id_usuario = input("Ingrese la identificación del usuario: ")
            # Validar credenciales de usuario
            usuario_encontrado = False
            for usuario in biblioteca.usuarios:
                if usuario.identificacion == id_usuario:
                    usuario_encontrado = True
                    break
            if usuario_encontrado:
                menuUsuario()
            else:
                print("Usuario no encontrado. Intente nuevamente.")
        elif opcion == "3":
            print("Saliendo del sistema de gestión de la biblioteca.")
            break
        else:
            print("Opción no válida. Por favor, seleccione una opción del menú.")


if __name__ == "__main__":
    inicioSesion()
