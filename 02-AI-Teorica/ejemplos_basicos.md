# 🧠 AI Teórica - Ejemplos Prácticos

## 🎯 **Objetivos de esta sección (9:30 - 11:30)**
- Entender cómo funcionan los LLMs
- Experimentar con tokens y context windows
- Ver las limitaciones en acción
- Primeros pasos con Copilot

---

## 📝 **Ejemplo 1: Autocompletado Básico**

### Instrucciones para el facilitador:
1. Abrir un nuevo archivo Python
2. Escribir solo el comentario y dejar que Copilot complete
3. Mostrar diferentes sugerencias con `Ctrl+Enter`

```python
# Función para calcular el área de un círculo
```

**💡 Tip**: Deja que Copilot complete esta función. Muestra cómo predice tokens basándose en el contexto.

---

## 📝 **Ejemplo 2: Generación de Comentarios**

### Instrucciones:
1. Escribir la función sin comentarios
2. Posicionar el cursor encima de la función
3. Escribir `# ` y dejar que Copilot genere la documentación

```python
def fibonacci(n):
    if n <= 1:
        return n
    return fibonacci(n-1) + fibonacci(n-2)

# [Aquí Copilot generará comentarios]
```

---

## 📝 **Ejemplo 3: Demostración de Context Window**

### Propósito: Mostrar cómo el contexto afecta las sugerencias

```python
# Sistema de gestión de biblioteca
class Libro:
    def __init__(self, titulo, autor, isbn):
        self.titulo = titulo
        self.autor = autor
        self.isbn = isbn

class Usuario:
    def __init__(self, nombre, id_usuario):
        self.nombre = nombre
        self.id_usuario = id_usuario

# Ahora pedimos a Copilot que cree una clase Biblioteca
# Observa cómo usa el contexto de las clases anteriores
class Biblioteca:
    # [Deja que Copilot complete basándose en el contexto]
```

---

## 📝 **Ejemplo 4: Limitaciones - Alucinaciones**

### Instrucciones: Demostrar que Copilot puede "alucinar"

```python
# Importar una librería que NO existe
# import superlibrary_2025  # ← Copilot podría sugerir esto

# Función usando métodos que no existen
def procesar_datos_con_ai():
    # Copilot podría sugerir métodos inexistentes de librerías reales
    pass
```

**⚠️ Punto de enseñanza**: Siempre verificar las sugerencias. Los LLMs pueden inventar APIs que no existen.

---

## 📝 **Ejemplo 5: Non-Deterministic Responses**

### Ejercicio para participantes:
1. Borrar el código generado
2. Escribir el mismo comentario nuevamente
3. Observar sugerencias diferentes

```python
# Función para ordenar una lista de diccionarios por una clave específica
```

**🔄 Repetir varias veces**: Las sugerencias cambiarán mostrando la naturaleza no-determinística.

---

## 🎛️ **Configuración de VS Code para la demostración**

### Settings importantes:
- `"github.copilot.enable": true`
- `"github.copilot.editor.enableAutoCompletions": true`
- `"github.copilot.editor.enableCodeActions": true`

### Shortcuts clave:
- `Tab`: Aceptar sugerencia
- `Esc`: Rechazar sugerencia
- `Ctrl+Enter`: Ver alternativas
- `Alt+]`: Siguiente sugerencia
- `Alt+[`: Sugerencia anterior

---

## 💭 **Conceptos para discutir**

### 🔤 Tokens en acción:
- Mostrar cómo una línea de código = ~10-15 tokens
- Explicar por qué nombres largos de variables "cuestan" más tokens

### 🧮 Context Window:
- Demostrar cómo código previo influye en sugerencias
- Mostrar qué pasa cuando el contexto es muy largo

### 🎯 Prompt Engineering básico:
- Comentarios más descriptivos = mejores sugerencias
- Nombres de funciones/variables claros ayudan al contexto

---

## 📊 **Ejercicio Interactivo: Conteo de Tokens**

```python
# Ejercicio: Los participantes estiman cuántos tokens tiene esta función

def calculate_compound_interest(principal_amount, annual_interest_rate, number_of_years, compounds_per_year=12):
    """
    Calcula el interés compuesto para una inversión inicial.
    
    Args:
        principal_amount: Monto inicial de la inversión
        annual_interest_rate: Tasa de interés anual (como decimal, ej: 0.05 para 5%)
        number_of_years: Número de años de la inversión
        compounds_per_year: Frecuencia de capitalización por año (default: 12 para mensual)
    
    Returns:
        float: Monto final después de aplicar interés compuesto
    """
    return principal_amount * (1 + annual_interest_rate / compounds_per_year) ** (compounds_per_year * number_of_years)
```

**🎯 Respuesta aproximada**: ~140-160 tokens

---

## 🎪 **Demostración Final: "El Truco de los LLMs"**

### Setup:
1. Crear un contexto muy específico de un dominio (ej: recetas de cocina)
2. Pedirle a Copilot que complete código relacionado
3. Mostrar cómo "salta" a completar código de programación manteniendo el contexto culinario

```python
# Receta: Pasta con salsa marinara
ingredientes = ["pasta", "tomates", "ajo", "cebolla", "aceite_oliva"]
tiempo_coccion = 20  # minutos

# Función para calcular porciones
# [Copilot generará código mezclando contexto culinario con programación]
```

---

## 🤔 **Preguntas para la Audiencia**

1. **¿Qué observaron sobre las sugerencias de Copilot?**
2. **¿Cómo cambió el código cuando cambiamos los comentarios?**
3. **¿Notaron alguna "alucinación" o sugerencia incorrecta?**
4. **¿Qué estrategias usarían para obtener mejores sugerencias?**

---

> **💡 Recuerda**: El objetivo no es la velocidad, sino entender cómo los LLMs procesan y generan código.