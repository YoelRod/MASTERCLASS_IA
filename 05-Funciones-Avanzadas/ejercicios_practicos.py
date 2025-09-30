# 🧪 Ejercicios Prácticos - Funciones Avanzadas

# Instrucciones: Usa Copilot Chat para completar estos ejercicios
# Practica los comandos: /explain, /fix, /tests, /doc

# ================================
# EJERCICIO 1: EXPLICACIÓN DE CÓDIGO
# ================================

def quicksort(arr, low=0, high=None):
    """Algoritmo de ordenamiento quicksort"""
    if high is None:
        high = len(arr) - 1
    
    if low < high:
        pi = partition(arr, low, high)
        quicksort(arr, low, pi - 1)
        quicksort(arr, pi + 1, high)
    
    return arr

def partition(arr, low, high):
    pivot = arr[high]
    i = low - 1
    
    for j in range(low, high):
        if arr[j] <= pivot:
            i += 1
            arr[i], arr[j] = arr[j], arr[i]
    
    arr[i + 1], arr[high] = arr[high], arr[i + 1]
    return i + 1

# TODO: Selecciona las funciones de arriba y usa Copilot Chat
# Prompt: "/explain ¿Qué hace este algoritmo paso a paso?"

# ================================
# EJERCICIO 2: REFACTORING
# ================================

def calcular_precio_final(precio_base, descuento_porcentaje, impuesto_porcentaje, es_miembro_premium, codigo_descuento, cantidad):
    """Función que necesita refactoring urgente"""
    if es_miembro_premium:
        if codigo_descuento == "PREMIUM20":
            descuento_adicional = 0.2
        elif codigo_descuento == "PREMIUM15":
            descuento_adicional = 0.15
        else:
            descuento_adicional = 0.1
    else:
        if codigo_descuento == "NUEVO10":
            descuento_adicional = 0.1
        elif codigo_descuento == "SAVE5":
            descuento_adicional = 0.05
        else:
            descuento_adicional = 0
    
    precio_con_descuento_base = precio_base * (1 - descuento_porcentaje / 100)
    precio_con_descuento_adicional = precio_con_descuento_base * (1 - descuento_adicional)
    precio_con_impuesto = precio_con_descuento_adicional * (1 + impuesto_porcentaje / 100)
    precio_final = precio_con_impuesto * cantidad
    
    return precio_final

# TODO: Selecciona la función de arriba y usa Copilot Chat
# Prompt: "Refactoriza este código aplicando principios SOLID y Clean Code. Separa responsabilidades y usa clases."

# ================================
# EJERCICIO 3: GENERACIÓN DE TESTS
# ================================

class CalculadoraBancaria:
    """Calculadora para operaciones bancarias"""
    
    def __init__(self):
        self.tasa_interes_anual = 0.05
        
    def calcular_interes_compuesto(self, capital_inicial, años, frecuencia_compuesta=12):
        """
        Calcula interés compuesto
        
        Args:
            capital_inicial: Monto inicial (debe ser > 0)
            años: Número de años (debe ser >= 0)
            frecuencia_compuesta: Veces por año que se compone (default: 12)
        
        Returns:
            float: Monto final redondeado a 2 decimales
            
        Raises:
            ValueError: Si algún parámetro es inválido
        """
        if capital_inicial <= 0:
            raise ValueError("El capital inicial debe ser positivo")
        if años < 0:
            raise ValueError("Los años no pueden ser negativos")
        if frecuencia_compuesta <= 0:
            raise ValueError("La frecuencia debe ser positiva")
            
        monto_final = capital_inicial * (1 + self.tasa_interes_anual / frecuencia_compuesta) ** (frecuencia_compuesta * años)
        return round(monto_final, 2)

# TODO: Selecciona la clase completa y usa Copilot Chat
# Prompt: "/tests Genera tests unitarios completos con pytest. Incluye casos edge, casos de error y validaciones."

# ================================
# EJERCICIO 4: DEBUGGING Y OPTIMIZACIÓN
# ================================

def encontrar_numeros_primos(limite):
    """Encuentra números primos hasta el límite - VERSIÓN LENTA"""
    primos = []
    for num in range(2, limite):
        es_primo = True
        for i in range(2, num):  # ⚠️ Este es el problema de performance
            if num % i == 0:
                es_primo = False
                break
        if es_primo:
            primos.append(num)
    return primos

# TODO: Selecciona la función de arriba y usa Copilot Chat
# Prompt: "/fix Este código es muy lento para números grandes. Optimiza y explica las mejoras."

def es_palindromo_lento(texto):
    """Versión ineficiente para detectar palíndromos"""
    texto_limpio = ""
    for char in texto:
        if char.isalnum():
            texto_limpio += char.lower()
    
    for i in range(len(texto_limpio)):
        if texto_limpio[i] != texto_limpio[len(texto_limpio) - 1 - i]:
            return False
    return True

# TODO: Optimiza también esta función usando Copilot Chat

# ================================
# EJERCICIO 5: ANÁLISIS DE CÓDIGO COMPLEJO
# ================================

from functools import wraps
import time
from typing import Callable, Any

def rate_limit(calls_per_second: int):
    """Decorador para limitar la frecuencia de llamadas a una función"""
    def decorator(func: Callable) -> Callable:
        last_called = [0.0]
        
        @wraps(func)
        def wrapper(*args, **kwargs) -> Any:
            elapsed = time.time() - last_called[0]
            left_to_wait = 1.0 / calls_per_second - elapsed
            if left_to_wait > 0:
                time.sleep(left_to_wait)
            ret = func(*args, **kwargs)
            last_called[0] = time.time()
            return ret
        return wrapper
    return decorator

@rate_limit(2)  # Máximo 2 llamadas por segundo
def api_call(endpoint: str) -> dict:
    """Simula llamada a API con rate limiting"""
    print(f"Llamando a {endpoint}")
    return {"status": "success", "data": "mock_data"}

# TODO: Análisis avanzado con Copilot Chat:
# 1. "Explica cómo funciona este decorador paso a paso"
# 2. "¿Qué problemas tendría en un ambiente multi-thread?"
# 3. "¿Cómo lo mejorarías para production?"

# ================================
# EJERCICIO 6: DOCUMENTACIÓN AUTOMÁTICA
# ================================

def algoritmo_sin_documentar(datos, umbral, metodo='promedio'):
    resultado = []
    if metodo == 'promedio':
        suma = sum(datos)
        avg = suma / len(datos)
        for item in datos:
            if item > avg * umbral:
                resultado.append(item)
    elif metodo == 'mediana':
        sorted_data = sorted(datos)
        n = len(sorted_data)
        mediana = sorted_data[n//2] if n % 2 == 1 else (sorted_data[n//2-1] + sorted_data[n//2]) / 2
        for item in datos:
            if item > mediana * umbral:
                resultado.append(item)
    return resultado

# TODO: Selecciona la función y usa Copilot Chat
# Prompt: "/doc Genera documentación completa con docstrings, tipos y ejemplos de uso."

# ================================
# DESAFÍO FINAL: PROBLEMA COMPLEJO
# ================================

# TODO: Pide a Copilot Chat que cree un sistema completo:
# Prompt: "Crea un sistema de cache LRU (Least Recently Used) con las siguientes características:
# - Capacidad máxima configurable
# - Métodos get() y put()
# - Operaciones O(1) en promedio
# - Thread-safe
# - Incluye tests unitarios
# - Documentación completa"

# ================================
# EVALUACIÓN DE RESULTADOS
# ================================

# Criterios para evaluar las respuestas de Copilot:
# ✅ Funcionalidad: ¿El código funciona correctamente?
# ✅ Eficiencia: ¿Se mejoraron los problemas de performance?
# ✅ Legibilidad: ¿El código es más fácil de entender?
# ✅ Mantenibilidad: ¿Se aplicaron buenas prácticas?
# ✅ Testing: ¿Los tests cubren casos importantes?
# ✅ Documentación: ¿Las explicaciones son claras y útiles?