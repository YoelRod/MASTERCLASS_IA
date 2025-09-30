# 🎯 Primeros Pasos con GitHub Copilot

Guía práctica para empezar a usar GitHub Copilot efectivamente desde el primer minuto.

## 🚀 **Tu Primera Sesión con Copilot**

### **Paso 1: Abrir VS Code y Verificar Estado**

```
1. Abrir VS Code
2. Crear nuevo archivo: test_copilot.py
3. Verificar ícono Copilot en status bar (debería estar activo ✅)
```

### **Paso 2: Primera Sugerencia**

```python
# Escribir solo esta línea y esperar sugerencias:
def saludar(

# Copilot debería sugerir algo como:
# def saludar(nombre):
#     return f"Hola, {nombre}!"
```

**¿Aparecieron sugerencias?** 
- ✅ **Sí**: ¡Perfecto! Presiona `Tab` para aceptar
- ❌ **No**: Verifica configuración en el documento anterior

## 🎭 **Tipos de Interacción con Copilot**

### **1. 💡 Autocompletado Contextual**

```python
# Ejemplo 1: Funciones matemáticas
def calcular_area_circulo(radio):
    # Copilot sugiere: return 3.14159 * radio ** 2
    
# Ejemplo 2: Validaciones
def es_email_valido(email):
    # Copilot sugiere validación con regex
    
# Ejemplo 3: Manipulación de datos
def procesar_lista_numeros(numeros):
    # Copilot sugiere filtros, map, reduce
```

### **2. 🗨️ Chat Interactivo (Ctrl+Shift+I)**

```
# Preguntas que puedes hacer:
"¿Cómo puedo optimizar esta función?"
"Explica este algoritmo paso a paso"
"Genera tests unitarios para esta clase"
"¿Qué hace este código SQL?"
```

### **3. 📝 Generación por Comentarios**

```python
# Función que convierte celsius a fahrenheit
# usando la fórmula F = (C * 9/5) + 32

# Copilot genera automáticamente:
def celsius_to_fahrenheit(celsius):
    return (celsius * 9/5) + 32
```

## 🏋️ **Ejercicios Prácticos**

### **Ejercicio 1: Funciones Básicas**

```python
# Paso 1: Escribe solo el comentario y nombre de función
# Función que calcula el factorial de un número
def factorial(

# Paso 2: Acepta la sugerencia con Tab
# Paso 3: Prueba la función generada
```

### **Ejercicio 2: Clases y Objetos**

```python
# Clase para representar un libro con título, autor y año
class Libro:

# Observa cómo Copilot genera:
# - Constructor (__init__)
# - Métodos de la clase
# - Representación (__str__)
```

### **Ejercicio 3: Trabajando con APIs**

```python
# Función para hacer GET request a una API REST
# y manejar errores de conexión
def obtener_datos_api(

# Copilot debería sugerir:
# - import requests
# - try/except para errores
# - validación de respuesta
```

## 🎯 **Comandos Esenciales**

### **Navegación de Sugerencias**
- `Alt + ]` - Siguiente sugerencia
- `Alt + [` - Sugerencia anterior
- `Tab` - Aceptar sugerencia actual
- `Esc` - Rechazar todas las sugerencias

### **Comandos de Chat**
- `Ctrl + Shift + I` - Abrir Copilot Chat
- `/explain` - Explicar código seleccionado
- `/fix` - Sugerir correcciones
- `/tests` - Generar tests
- `/doc` - Generar documentación

### **Comandos VS Code + Copilot**
- `Ctrl + Shift + P` → "Copilot: Generate" - Forzar generación
- `Ctrl + Shift + P` → "Copilot: Toggle" - Activar/desactivar

## 🎨 **Técnicas de Prompt Efectivas**

### **❌ Prompts Poco Efectivos**
```python
# Mal: Muy vago
def procesar():

# Mal: Sin contexto
def func(x):
```

### **✅ Prompts Efectivos**
```python
# Bueno: Específico y descriptivo
def calcular_descuento_por_volumen(cantidad, precio_unitario, descuento_porcentaje):

# Bueno: Con contexto de negocio
# Función para procesar pagos de e-commerce
# Valida tarjeta, calcula impuestos y genera factura
def procesar_pago_ecommerce(
```

### **🚀 Prompts Avanzados**
```python
# Excelente: Especifica algoritmo y casos edge
# Algoritmo de búsqueda binaria que:
# - Maneja arrays vacíos
# - Retorna -1 si no encuentra el elemento
# - Tiene complejidad O(log n)
def busqueda_binaria(array_ordenado, elemento_buscar):
```

## 🔍 **Debugging con Copilot**

### **Usar Chat para Debugging**

```python
# Código con problema:
def dividir(a, b):
    return a / b

# En Copilot Chat escribir:
# "/fix Este código puede fallar con división por cero"
```

### **Explicar Errores**
```python
# Seleccionar código con error y preguntar:
# "¿Por qué este código da IndexError?"
# "¿Cómo puedo manejar esta excepción?"
```

## 📊 **Métricas de Efectividad**

### **¿Cómo Saber si lo Estás Usando Bien?**

**Señales Positivas:**
- ✅ Sugerencias **relevantes** al contexto
- ✅ **Aceptas** 60%+ de las sugerencias
- ✅ **Reduces tiempo** escribiendo boilerplate
- ✅ **Aprendes** nuevos patrones y librerías

**Señales de Mejora:**
- ⚠️ Sugerencias **irrelevantes** constantemente
- ⚠️ **Rechazas** la mayoría de sugerencias
- ⚠️ **No entiendes** el código generado
- ⚠️ **Copias ciegamente** sin revisar

## 🎓 **Próximos Pasos**

### **Una Vez Dominado lo Básico:**
1. **Explorar** funcionalidades avanzadas
2. **Crear** biblioteca personal de prompts
3. **Integrar** en workflow diario
4. **Compartir** técnicas con el equipo

### **Recursos Adicionales:**
- **GitHub Copilot Docs**: docs.github.com/copilot
- **Ejemplos**: github.com/github/copilot-docs
- **Community**: github.community

## 🏆 **Desafío Personal**

**Durante los próximos 7 días:**

1. **Día 1-2**: Usa Copilot para autocompletado básico
2. **Día 3-4**: Experimenta con chat para explicaciones
3. **Día 5-6**: Genera tests y documentación
4. **Día 7**: Integra todo en un mini-proyecto

**Meta**: Que Copilot se vuelva natural en tu flujo de trabajo diario.

## ➡️ **Continuemos**

Ahora que dominas lo básico, vamos a profundizar en la teoría de IA que hace posible GitHub Copilot.

**Continúa con:** [02-AI-Teorica](../02-AI-Teorica/README.md)

---

> 💡 **Recuerda**: La clave del éxito con Copilot es la **práctica constante** y **entender** el código que genera, no solo copiarlo.