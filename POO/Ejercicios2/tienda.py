"""Crea una clase "Producto" con atributos como nombre, precio y cantidad en
stock. Luego, crea una clase "Tienda" que contenga una lista de productos
disponibles y métodos para agregar productos, mostrar el inventario y
realizar una compra."""

class Producto:
    def __init__(self, nombre, precio, cantidad):
        self.nombre = nombre
        self.precio = precio
        self.cantidad = cantidad

class Tienda:
    def __init__(self):
        self.productos = []

    def addProducto(self, producto):
        self.productos.append(producto)
        print(f"Producto '{producto.nombre}' agregado a la tienda.")
    
    def showInventario(self):
        print("Inventario de la Tienda: ")
        for p in self.productos:
            print(f"- {p.nombre}: ${p.precio} (Cantidad: {p.cantidad})")

    def makeCompra(self, nombreProducto, cantidad):
        for p in self.productos:
            if p.nombre == nombreProducto:
                if p.cantidad >= cantidad:
                    p.cantidad -= cantidad
                    total = p.precio * cantidad
                    print(f"Compra realizada: {cantidad} x {p.nombre} por ${total}.")
                else:
                    print(f"No hay suficiente stock de '{p.nombre}'. Cantidad disponible: {p.cantidad}.")
                return
        else:    
            print(f"Producto '{nombreProducto}' no encontrado en la tienda.")
                
            
# Ejemplo de uso
tienda = Tienda()
producto1 = Producto("Laptop", 1000, 5)
producto2 = Producto("Smartphone", 500, 10)
tienda.addProducto(producto1)
tienda.addProducto(producto2)
tienda.showInventario()
tienda.makeCompra("Laptop", 2)
tienda.showInventario()
tienda.makeCompra("Smartphone", 10)
tienda.showInventario()
tienda.makeCompra("Laptop", 5)
tienda.showInventario()
tienda.makeCompra("Tablet", 1)
tienda.showInventario()