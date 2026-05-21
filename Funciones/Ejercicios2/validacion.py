"""Crea un programa que valide un formulario de registro. Crea una función
llamada validar_formulario que reciba diferentes campos de un formulario
(nombre, correo electrónico y número de teléfono) y verifique si los valores
ingresados cumplen con los requisitos especificados, siendo estos:
1. Que el nombre tenga una longitud minima de 3 caracteres
2. Que el teléfono este conformado por dígitos y tenga una longitud de 9
caracteres
3. Que el email contenga un “@“ y un “.”"""


def validar_formulario(nombre, correo, telefono):
    if len(nombre) < 3:
        return "El nombre debe tener al menos 3 caracteres."
    if not telefono.isdigit() or len(telefono) != 9:
        return "El telefono debe contener solo digitos y tener una longitud de 9 caracteres."
    if "@" not in correo or "." not in correo:
        return "El correo debe contener un '@' y un '.'."
    return "Formulario valido."


# Ejemplo de uso
def prueba_validacion():
    nombre = input("Ingrese su nombre: ")
    correo = input("Ingrese su correo electrónico: ")
    telefono = input("Ingrese su número de teléfono: ")
    resultado = validar_formulario(nombre, correo, telefono)
    print(resultado)


