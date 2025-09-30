# 🚀 Funciones Avanzadas de Copilot

## 🎯 **Objetivos de esta sección (14:00 - 15:00)**
- Dominar Copilot Chat para explicaciones y refactoring
- Generar tests automáticamente
- Usar Copilot para debugging y optimización
- Técnicas avanzadas de prompt engineering

---

## 💬 **Copilot Chat - Tu Asistente IA Conversacional**

### 🔧 **Cómo activar Copilot Chat:**
- **Inline Chat**: `Ctrl+I` (Windows) / `Cmd+I` (macOS)
- **Panel lateral**: Icono de chat en la barra lateral
- **Quick Chat**: `Ctrl+Shift+I` (Windows) / `Cmd+Shift+I` (macOS)

### 💡 **Comandos especiales del Chat:**

| Comando | Descripción | Ejemplo |
|---------|-------------|---------|
| `/explain` | Explica el código seleccionado | `/explain` |
| `/fix` | Sugiere correcciones | `/fix este error de sintaxis` |
| `/doc` | Genera documentación | `/doc para esta función` |
| `/tests` | Crea tests unitarios | `/tests para esta clase` |
| `/new` | Crea nuevo archivo | `/new crear componente React` |

---

## 📚 **Ejemplo 1: Explicación de Código**

### 🎯 **Ejercicio práctico:**

1. Selecciona el código abajo
2. Abre Copilot Chat (`Ctrl+I`)
3. Escribe: `/explain ¿Qué hace esta función?`

```python
def quicksort(arr, low=0, high=None):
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
```

### 💬 **Preguntas avanzadas para el Chat:**
- "¿Cuál es la complejidad temporal de esta función?"
- "¿Hay alguna forma de optimizar este código?"
- "¿Qué pasaría si el array está vacío?"
- "Explícame línea por línea el algoritmo de partición"

---

## 🔧 **Ejemplo 2: Refactoring Automático**

### 📝 **Código que necesita refactoring:**

```python
# Este código funciona pero está mal estructurado
def calcular_precio_final(precio_base, descuento_porcentaje, impuesto_porcentaje, es_miembro_premium, codigo_descuento, cantidad):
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
```

### 🎯 **Ejercicio de Refactoring:**

1. Selecciona el código completo
2. Abre Copilot Chat
3. Prompt: "Refactoriza este código para que sea más limpio y mantenible. Usa clases, separa responsabilidades y aplica principios SOLID."

---

## 🧪 **Ejemplo 3: Generación de Tests Automática**

### 📋 **Función para testear:**

```python
class CalculadoraBancaria:
    def __init__(self):
        self.tasa_interes_anual = 0.05
        
    def calcular_interes_compuesto(self, capital_inicial, años, frecuencia_compuesta=12):
        """
        Calcula interés compuesto
        
        Args:
            capital_inicial: Monto inicial
            años: Número de años
            frecuencia_compuesta: Veces por año que se compone (default: 12 mensual)
        """
        if capital_inicial <= 0:
            raise ValueError("El capital inicial debe ser positivo")
        if años < 0:
            raise ValueError("Los años no pueden ser negativos")
        if frecuencia_compuesta <= 0:
            raise ValueError("La frecuencia debe ser positiva")
            
        monto_final = capital_inicial * (1 + self.tasa_interes_anual / frecuencia_compuesta) ** (frecuencia_compuesta * años)
        return round(monto_final, 2)
```


- ❌ Casos de error (valores negativos)
- 🔢 Casos de precisión (números decimales)

---

## 🐛 **Ejemplo 4: Debugging Asistido**

### 🔍 **Código con bug:**

```python
def encontrar_numeros_primos(limite):
    primos = []
    for num in range(2, limite):
        es_primo = True
        for i in range(2, num):  # ⚠️ BUG AQUÍ
            if num % i == 0:
                es_primo = False
                break
        if es_primo:
            primos.append(num)
    return primos

# Este código es muy lento para números grandes
resultado = encontrar_numeros_primos(1000)
print(f"Encontré {len(resultado)} números primos")
```

### 🎯 **Ejercicio de Debugging:**

1. Selecciona el código
2. Copilot Chat: `/fix Este código es muy lento. ¿Puedes optimizarlo y explicar qué estaba mal?`

**Expectativa**: Copilot debería sugerir:
- Usar algoritmo de la Criba de Eratóstenes
- Optimizar el rango del loop interno (`range(2, int(num**0.5) + 1)`)
- Agregar optimizaciones adicionales

---

## 📊 **Ejemplo 5: Análisis de Código Complejo**

### 🧩 **Código complejo para analizar:**

```python
from functools import wraps
import time
from typing import Callable, Any

def rate_limit(calls_per_second: int):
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
    print(f"Llamando a {endpoint}")
    return {"status": "success", "data": "mock_data"}
```

### 💬 **Preguntas avanzadas:**

1. **Análisis**: "Explica cómo funciona este decorador paso a paso"
2. **Problemas**: "¿Qué problemas podría tener este código en un ambiente multi-thread?"
3. **Mejoras**: "¿Cómo mejorarías este rate limiter?"
4. **Alternativas**: "¿Conoces alguna librería que haga esto mejor?"

---

## 🎨 **Técnicas Avanzadas de Prompt Engineering**

### 🎯 **Prompts más efectivos:**

#### ❌ **Prompt malo:**
"Haz una función"

#### ✅ **Prompt bueno:**
"Crea una función que tome una lista de diccionarios con datos de empleados (nombre, salario, departamento) y devuelva el salario promedio por departamento, ordenado de mayor a menor. Incluye manejo de errores y documentación."

### 📝 **Plantillas de prompts efectivos:**

#### **Para explicaciones:**
```
"/explain Explica este código como si fuera para un [nivel: junior/senior]. 
Incluye: qué hace, cómo funciona, y por qué se eligió esta implementación."
```

#### **Para refactoring:**
```
"Refactoriza este código aplicando [principio específico: SOLID/DRY/Clean Code]. 
Mantén la funcionalidad original pero mejora [aspecto: legibilidad/performance/mantenibilidad]."
```

#### **Para debugging:**
```
"/fix Este código tiene [problema específico: performance/lógica/memoria]. 
Identifica el issue, explica por qué sucede, y propone una solución optimizada."
```

#### **Para tests:**
```
"/tests Genera tests para esta función incluyendo:
- Casos happy path
- Casos edge (valores límite)  
- Casos de error (excepciones)
- Tests de performance si aplica"
```

---

## 🏆 **Workshop Práctico: Debugging Challenge**

### ⏱️ **Tiempo: 15 minutos**

#### 🎯 **Desafío**: Usar Copilot Chat para resolver estos problemas:

#### **Problema 1: Performance**
```python
# Este código es MUY lento
def es_palindromo_lento(texto):
    texto_limpio = ""
    for char in texto:
        if char.isalnum():
            texto_limpio += char.lower()
    
    for i in range(len(texto_limpio)):
        if texto_limpio[i] != texto_limpio[len(texto_limpio) - 1 - i]:
            return False
    return True
```

#### **Problema 2: Bug lógico**
```python
# Esta función debería calcular el promedio de una lista
def calcular_promedio(numeros):
    suma = 0
    for num in numeros:
        suma += num
    promedio = suma / len(numeros)  # ⚠️ ¿Qué pasa si la lista está vacía?
    return promedio
```

#### **Problema 3: Código confuso**
```python
# ¿Qué hace esta función? ¡Ni el autor se acuerda!
def misterio(x, y):
    a, b = 0, 1
    for _ in range(y):
        a, b = b, a + b
    return a * x
```

### 🏁 **Entregables:**
1. Versión optimizada de cada función
2. Explicación de los problemas encontrados
3. Tests unitarios para las versiones corregidas

---

## 💡 **Tips Avanzados**

### 🎯 **Para obtener mejores resultados:**

1. **Sé específico**: En lugar de "mejora esto", di "optimiza el performance de este algoritmo O(n²)"
2. **Da contexto**: "Este código es para una API REST que maneja 1000 requests/segundo"
3. **Especifica constraints**: "Usa solo librerías estándar de Python"
4. **Pide alternativas**: "Dame 3 enfoques diferentes para resolver esto"
5. **Solicita explicaciones**: "Explica por qué esta solución es mejor"

### 🚀 **Workflow recomendado:**

1. **Escribir** código funcional básico
2. **Copilot Chat** para análisis y mejoras
3. **Refactoring** basado en sugerencias
4. **Tests** automáticos con `/tests`
5. **Documentación** con `/doc`
6. **Validación** final con más preguntas al chat

---

> 💫 **Recuerda**: Copilot Chat no es solo para código, también es excelente para explicaciones, arquitectura de software, y resolución de problemas conceptuales.### 🎯 **Ejercicio de Testing:**

1. Selecciona la clase completa
2. Copilot Chat: `/tests Genera tests unitarios completos con pytest. Incluye casos edge, casos de error y validaciones.`

**Casos que debería incluir:**
- ✅ Casos normales (capital positivo, años positivos)
- ⚠️ Casos edge (capital = 0, años = 0)