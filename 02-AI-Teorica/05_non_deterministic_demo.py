# Ejemplo 5: Non-Deterministic Behavior
# Objetivo: Demostrar que Copilot puede dar respuestas diferentes a la misma entrada

# EXPERIMENTO: Repetir el mismo prompt varias veces
# Instrucciones:
# 1. Escribe el comentario abajo
# 2. Deja que Copilot complete
# 3. Borra el código generado
# 4. Repite el mismo comentario
# 5. Observa las diferencias

# RONDA 1: Escribe este comentario y deja que Copilot complete
# Función para ordenar una lista de diccionarios por una clave específica


# RONDA 2: Borra el código de arriba, escribe el MISMO comentario aquí


# RONDA 3: Repite una vez más


# EXPERIMENTO 2: Contextos similares, resultados diferentes
# Prueba estas variaciones ligeramente diferentes:

# Versión A: "Crear una función que sume dos números"


# Versión B: "Función que suma dos números"


# Versión C: "Sumar dos números"


# EXPERIMENTO 3: Orden de importaciones
# El orden puede afectar las sugerencias

# Opción 1:
import math
import random
import os
# Función para generar números aleatorios con distribución normal


# Opción 2: 
import os
import random
import math
# Función para generar números aleatorios con distribución normal


# EJERCICIO PARA PARTICIPANTES:
# Forma equipos de 2-3 personas
# Cada equipo escribe el MISMO prompt
# Comparen las diferentes sugerencias que obtuvieron
# Discutan cuál prefieren y por qué

# PROMPT COMÚN: "Función para validar un email"


# REFLEXIÓN:
# ¿Por qué sucede esto?
# - Los LLMs usan probabilidades para generar tokens
# - Hay múltiples respuestas "correctas" posibles  
# - El sampling (muestreo) introduce aleatoriedad
# - El contexto previo puede influir sutilmente

# IMPLICACIONES PRÁCTICAS:
# - Si no te gusta una sugerencia, prueba de nuevo
# - Usa Ctrl+Enter para ver alternativas
# - Los prompts más específicos tienden a ser más consistentes
# - Guarda las buenas sugerencias para reutilizarlas