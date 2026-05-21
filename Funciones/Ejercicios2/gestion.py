'''Crea un programa que permita gestionar las ventas de una tienda. Utiliza una
estructura de datos adecuada para almacenar la información de las ventas
(por ejemplo, una lista de diccionarios). Implementa dos funciones, una para
agregar el producto vendido con su precio y otro para mostrar las ventas de
productos con sus respectivos precios.
(La base de datos puede tener la forma [{“Producto”: producto1, “Precio”:
precio1}, {“Producto”: producto2, “Precio”: precio2}…])'''

ventas = []

def agregar_producto(producto, precio):
    venta = {"Producto": producto, "Precio": precio}
    ventas.append(venta)

def mostrar_ventas():
    for venta in ventas:
        print(f"Producto: {venta['Producto']}, Precio: {venta['Precio']}")

# Ejemplo de uso
agregar_producto("Camiseta", 20)
agregar_producto("Pantalón", 40)
agregar_producto("Zapatos", 60)

mostrar_ventas()

print(ventas)