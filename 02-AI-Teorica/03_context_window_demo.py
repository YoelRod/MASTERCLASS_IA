# Ejemplo 3: Context Window en acción
# Instrucciones: Observa cómo el contexto anterior influye en las sugerencias

# Sistema de gestión de biblioteca
class Libro:
    def __init__(self, titulo, autor, isbn):
        self.titulo = titulo
        self.autor = autor
        self.isbn = isbn
        self.disponible = True

class Usuario:
    def __init__(self, nombre, id_usuario):
        self.nombre = nombre
        self.id_usuario = id_usuario
        self.libros_prestados = []

# EJERCICIO: Posiciona el cursor después de "class Biblioteca:" y deja que Copilot complete
# Observa cómo usa el contexto de las clases Libro y Usuario
class Biblioteca:
    # [Aquí Copilot debería sugerir métodos como prestar_libro, devolver_libro, etc.]
    pass


# SEGUNDO EJERCICIO: Ahora pide una función que use estas clases
# Función para procesar una transacción de préstamo
def procesar_prestamo():
    # [Copilot debería generar código que use las clases Libro, Usuario y Biblioteca]
    pass


# TERCER EJERCICIO: Cambia el contexto agregando clases de un dominio diferente
class Vehiculo:
    def __init__(self, marca, modelo, año):
        self.marca = marca
        self.modelo = modelo
        self.año = año

# Ahora pide a Copilot que complete una nueva clase
# Observa cómo el contexto cambió las sugerencias
class Garage:
    # [Copilot debería sugerir métodos relacionados con vehículos, no con biblioteca]
    pass