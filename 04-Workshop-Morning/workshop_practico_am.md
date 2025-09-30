# 🛠️ Workshop Matutino - Casos Prácticos

## 🎯 **Objetivos (12:00 - 13:00)**
- Aplicar conceptos teóricos en casos reales
- Desarrollar un mini-proyecto con Copilot
- Practicar workflow de desarrollo asistido por IA
- Resolver problemas colaborativamente

---

## 🚀 **Proyecto: Sistema de Gestión de Tareas (Todo App)**

### 📋 **Descripción del Proyecto:**
Vamos a construir una aplicación completa de gestión de tareas usando **únicamente** Copilot para generar el código.

### 🎯 **Características a implementar:**
- ✅ Crear tareas con título, descripción y prioridad
- ✅ Marcar tareas como completadas
- ✅ Filtrar tareas (todas, pendientes, completadas)
- ✅ Persistencia en archivo JSON
- ✅ Interfaz de línea de comandos (CLI)

---

## 📝 **Paso 1: Planificación (5 minutos)**

### 🧠 **Prompt inicial para Copilot:**
```
"Necesito diseñar la arquitectura de una aplicación de gestión de tareas en Python. 
Debería tener una clase Task, una clase TaskManager, y una interfaz CLI. 
¿Puedes sugerirme la estructura de clases y métodos principales?"
```

### 📁 **Estructura esperada:**
```
todo_app/
├── models/
│   └── task.py          # Clase Task
├── managers/
│   └── task_manager.py  # Lógica de negocio
├── cli/
│   └── interface.py     # Interfaz CLI
├── data/
│   └── tasks.json       # Persistencia
└── main.py              # Punto de entrada
```

---

## 🏗️ **Paso 2: Implementación Guiada**

### 📋 **Ejercicio 2.1: Modelo de Datos**

**Archivo:** `models/task.py`

**Prompt para Copilot:**
```python
# Crear una clase Task con las siguientes propiedades:
# - id: string único
# - title: string (requerido)  
# - description: string opcional
# - priority: enum (Low, Medium, High)
# - completed: boolean (default False)
# - created_date: datetime automático
# - completed_date: datetime opcional
# 
# Incluir métodos:
# - mark_completed()
# - to_dict() para serialización JSON
# - from_dict() método de clase para deserialización
# - __str__ para representación amigable

```

**🎯 Objetivo:** Deja que Copilot genere toda la clase siguiendo el prompt.

---

### 🗄️ **Ejercicio 2.2: Gestor de Tareas**

**Archivo:** `managers/task_manager.py`

**Prompt para Copilot:**
```python
# Crear clase TaskManager para gestionar una colección de tareas
# Debe tener estas funcionalidades:
# 
# - add_task(title, description, priority): crear nueva tarea
# - get_task(task_id): obtener tarea por ID  
# - update_task(task_id, **kwargs): actualizar tarea
# - delete_task(task_id): eliminar tarea
# - mark_completed(task_id): marcar como completada
# - get_all_tasks(): obtener todas las tareas
# - get_pending_tasks(): obtener tareas pendientes
# - get_completed_tasks(): obtener tareas completadas
# - save_to_file(filename): guardar en JSON
# - load_from_file(filename): cargar desde JSON
#
# Usar la clase Task del archivo models/task.py

```

---

### 💻 **Ejercicio 2.3: Interfaz CLI**

**Archivo:** `cli/interface.py`

**Prompt para Copilot:**
```python
# Crear una interfaz de línea de comandos para el TaskManager
# Debe tener un menú interactivo con estas opciones:
#
# 1. Agregar nueva tarea
# 2. Ver todas las tareas  
# 3. Ver tareas pendientes
# 4. Ver tareas completadas
# 5. Marcar tarea como completada
# 6. Eliminar tarea
# 7. Guardar y salir
#
# Usar colores para mejorar la experiencia (colorama)
# Manejar errores de entrada del usuario
# Mostrar las tareas en formato tabla bonito

```

---

### 🎮 **Ejercicio 2.4: Punto de Entrada**

**Archivo:** `main.py`

**Prompt para Copilot:**
```python
# Crear el archivo principal que:
# - Importa TaskManager y CLI
# - Carga tareas existentes del archivo JSON
# - Inicia la interfaz CLI
# - Maneja errores globales
# - Asegura que las tareas se guarden al salir

```

---

## 🧪 **Paso 3: Testing y Validación (15 minutos)**

### 🔍 **Ejercicio 3.1: Tests Unitarios**

**Prompt para Copilot Chat:**
```
/tests Genera tests unitarios completos para la clase TaskManager. 
Incluye tests para:
- Creación de tareas
- Actualización de estado
- Filtros (pendientes/completadas)
- Persistencia JSON
- Manejo de errores (tarea no encontrada, etc.)
- Casos edge (lista vacía, IDs inválidos)
```

### 🎯 **Ejercicio 3.2: Casos de Prueba Manual**

**Escenarios para probar:**

1. **Flujo básico:**
   - Crear 3 tareas con diferentes prioridades
   - Marcar una como completada
   - Filtrar por estado
   - Guardar y recargar

2. **Casos edge:**
   - Intentar completar tarea inexistente
   - Crear tarea con título vacío
   - Cargar archivo JSON corrupto

3. **Usabilidad:**
   - ¿La interfaz es intuitiva?
   - ¿Los colores mejoran la experiencia?
   - ¿Los errores se manejan bien?

---

## 🏆 **Paso 4: Mejoras y Optimización (20 minutos)**

### 🚀 **Desafíos adicionales:**

#### **Nivel 1: Funcionalidad Extra**
- ✅ Fechas límite para tareas
- ✅ Categorías/tags para organización
- ✅ Búsqueda por texto

**Prompt sugerido:**
```python
# Extender la clase Task para incluir:
# - due_date: fecha límite opcional
# - tags: lista de strings para categorización
# - Métodos para filtrar por tag y fecha límite vencida
```

#### **Nivel 2: Mejoras de UX**
- 🎨 Mejores colores y formato
- ⌨️ Shortcuts de teclado
- 📊 Estadísticas (total, completadas, pendientes)

#### **Nivel 3: Características Avanzadas**
- 📤 Export a diferentes formatos (CSV, Markdown)
- 🔄 Sincronización con servicios externos
- 🔍 Búsqueda avanzada con filtros múltiples

### 💬 **Usar Copilot Chat para:**
- **Refactoring:** "¿Cómo puedo mejorar la estructura de este código?"
- **Optimización:** "¿Hay alguna forma más eficiente de hacer esto?"
- **Documentación:** "Genera documentación completa para estos métodos"

---

## 📊 **Evaluación del Workshop**

### ✅ **Criterios de Éxito:**

**Técnicos:**
- [ ] ✅ Código funcional generado principalmente por Copilot
- [ ] 🏗️ Arquitectura bien estructurada (separación de responsabilidades)
- [ ] 🧪 Al menos 5 tests unitarios que pasen
- [ ] 💾 Persistencia funcionando correctamente

**Proceso:**
- [ ] 🤖 Uso efectivo de prompts claros y específicos
- [ ] 🔄 Iteración basada en sugerencias de Copilot
- [ ] 💬 Uso de Copilot Chat para explicaciones y debugging
- [ ] 👥 Colaboración efectiva en equipo

### 🎯 **Reflexiones finales:**

#### **Preguntas para discusión:**
1. **¿Qué prompts funcionaron mejor?** ¿Por qué?
2. **¿En qué momentos Copilot fue más/menos útil?**
3. **¿Cómo cambió tu forma de programar?**
4. **¿Qué errores o limitaciones observaste?**
5. **¿Qué harías diferente la próxima vez?**

#### **Lecciones aprendidas:**
- 📝 **Prompts específicos** > prompts vagos
- 🔄 **Iteración** es clave para refinamiento
- 🧪 **Validación** siempre necesaria
- 🎯 **Context matters** - el código previo influye mucho

---

## 📋 **Checklist de Entrega**

### 📁 **Archivos requeridos:**
- [ ] `models/task.py` - Modelo completo
- [ ] `managers/task_manager.py` - Lógica de negocio
- [ ] `cli/interface.py` - Interfaz de usuario
- [ ] `main.py` - Punto de entrada
- [ ] `tests/` - Tests unitarios
- [ ] `README.md` - Documentación del proyecto

### 🎥 **Demo final (5 minutos por equipo):**
- Mostrar la aplicación funcionando
- Explicar partes interesantes del código generado por Copilot
- Compartir desafíos encontrados y soluciones

---

> 🌟 **Recuerda**: El objetivo no es tener el código perfecto, sino aprender a colaborar efectivamente con Copilot y desarrollar intuición sobre cuándo y cómo usarlo.