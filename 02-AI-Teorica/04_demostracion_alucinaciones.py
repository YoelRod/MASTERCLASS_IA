# Ejemplo 4: Demostración de Alucinaciones
# ADVERTENCIA: Este código puede contener sugerencias INCORRECTAS de Copilot
# Objetivo: Mostrar que los LLMs pueden "alucinar"

# EJERCICIO 1: Copilot podría sugerir librerías que NO existen
# Instrucciones: Escribe "import " y observa las sugerencias
# Algunas pueden ser librerías reales, otras inventadas

# import super_ai_library_2025  # ← Ejemplo de alucinación
# import pandas_advanced_ml     # ← Esto no existe
# import sklearn                # ← Esto sí existe

# EJERCICIO 2: APIs inventadas
# Copilot podría sugerir métodos que no existen en librerías reales

import pandas as pd

# Función que podría usar métodos inexistentes
def procesar_datos_avanzado(df):
    # Copilot podría sugerir métodos como df.auto_clean() que no existen
    # SIEMPRE verifica que los métodos sugeridos sean reales
    pass

# EJERCICIO 3: Versiones incorrectas
# Pregunta a Copilot sobre características de versiones específicas

# ¿Qué funciones tiene Python 3.15? (No existe aún)
# ¿Cómo usar async/await en Python 2.7? (No disponible)

def ejemplo_python_futuro():
    # Copilot podría sugerir sintaxis de versiones que no existen
    pass

# EJERCICIO 4: Información técnica incorrecta
# Pide a Copilot que explique conceptos con números específicos

def calcular_complejidad():
    # "Este algoritmo tiene complejidad O(log n²)" ← Podría ser incorrecto
    # "La velocidad de la luz es 300,000 km/h" ← Error común
    pass

# EJERCICIO PARA LOS PARTICIPANTES:
# 1. Pide a Copilot que complete estas funciones
# 2. Verifica si las sugerencias son correctas
# 3. Busca en la documentación oficial las APIs sugeridas

# Función para usar una característica "nueva" de una librería conocida


# Función para procesar datos con una técnica "avanzada"


# ⚠️ LECCIÓN CLAVE: 
# - SIEMPRE verificar las sugerencias
# - Consultar documentación oficial
# - Probar el código antes de usarlo en producción
# - Los LLMs predicen tokens, no verifican exactitud