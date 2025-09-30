# 🆘 Guía de Solución de Problemas - GitHub Copilot

## 🎯 **¿Atascado? Sigue estos pasos**

Recuerda la filosofía del workshop: *"No te rindas. Cambia la perspectiva y sigue adelante"*

### 🔄 **Proceso de 5 Pasos**

1. **🔄 Reformula tu prompt** - Cambia la perspectiva
2. **🔍 Divide el problema** en pasos más pequeños  
3. **💬 Inicia un nuevo chat** - Contexto fresco
4. **👥 Pide ideas** a tus colegas sobre prompts
5. **🆘 Consulta en Slack** del workshop: `#latam-ai-masterclass`

---

## 🚨 **Problemas Técnicos Comunes**

### ❌ **Copilot no responde o no sugiere nada**

#### **Diagnóstico rápido:**
```bash
# 1. Verificar estado en la barra inferior de VS Code
# Debe mostrar "GitHub Copilot" activo (no tachado)

# 2. Check status
Ctrl+Shift+P > "GitHub Copilot: Check Status"

# 3. Ver logs
Ctrl+Shift+P > "Developer: Toggle Developer Tools"
# Ir a Console y buscar errores relacionados con copilot
```

#### **Soluciones paso a paso:**

**Nivel 1: Soluciones básicas**
```bash
# Reiniciar Copilot
Ctrl+Shift+P > "GitHub Copilot: Restart Language Server"

# Recargar ventana
Ctrl+Shift+P > "Developer: Reload Window" 
```

**Nivel 2: Re-autenticación**
```bash
# Sign out y sign in nuevamente
Ctrl+Shift+P > "GitHub Copilot: Sign Out"
Ctrl+Shift+P > "GitHub Copilot: Sign In"
# Seguir proceso de autenticación en el browser
```

**Nivel 3: Configuración**
```json
// Verificar settings.json
{
    "github.copilot.enable": true,
    "github.copilot.editor.enableAutoCompletions": true,
    "github.copilot.editor.enableCodeActions": true
}
```

**Nivel 4: Reinstalación**
```bash
# Desinstalar extensión
Ctrl+Shift+P > "Extensions: Show Installed Extensions"
# Buscar "GitHub Copilot" > Uninstall

# Reinstalar
Ctrl+Shift+P > "Extensions: Install Extensions" 
# Buscar "GitHub Copilot" > Install
```

### 🐌 **Copilot es muy lento**

#### **Optimizaciones de performance:**

```json
// settings.json - Configuración optimizada
{
    "github.copilot.advanced": {
        "length": 300,           // Reducir longitud máxima
        "temperature": 0.1,      // Menos aleatorio = más rápido  
        "top_p": 0.1            // Menos opciones = más rápido
    },
    "editor.quickSuggestionsDelay": 100,  // Delay más largo
    "editor.inlineSuggest.enabled": true
}
```

#### **Factores que afectan velocidad:**
- **Conexión a internet**: Copilot requiere conexión estable
- **Tamaño del archivo**: Archivos >1000 líneas pueden ser lentos
- **Complejidad del contexto**: Muchos imports y dependencias
- **Recursos del sistema**: RAM y CPU disponibles

### 🤔 **Sugerencias irrelevantes o de mala calidad**

#### **Mejoras de contexto:**

**❌ Contexto pobre:**
```python
# Malo - muy genérico
data = []
def process():
```

**✅ Contexto rico:**
```python
# Bueno - específico y claro
from typing import List, Dict
from datetime import datetime

usuarios_activos: List[Dict[str, str]] = []

def validar_formato_email_corporativo(email: str) -> bool:
    """Valida que el email tenga formato correcto para dominio empresarial."""
```

#### **Técnicas para mejorar sugerencias:**

1. **Usa nombres descriptivos**
   ```python
   # ❌ Genérico
   def calc(x, y):
   
   # ✅ Específico  
   def calcular_interes_compuesto_mensual(capital_inicial: float, tasa_anual: float):
   ```

2. **Proporciona tipos y documentación**
   ```python
   def procesar_ventas(datos_csv: str, fecha_inicio: datetime) -> Dict[str, float]:
       """
       Procesa archivo CSV de ventas y calcula métricas para el período.
       
       Args:
           datos_csv: Ruta al archivo CSV con datos de ventas
           fecha_inicio: Fecha de inicio del período de análisis
       
       Returns:
           Diccionario con métricas: total_ventas, productos_top, crecimiento
       """
       # Copilot tendrá excelente contexto aquí
   ```

3. **Estructura el código lógicamente**
   ```python
   # Establecer dominio primero
   from dataclasses import dataclass
   from enum import Enum
   
   class EstadoPedido(Enum):
       PENDIENTE = "pendiente"
       PROCESANDO = "procesando" 
       ENVIADO = "enviado"
   
   @dataclass
   class Pedido:
       id: str
       estado: EstadoPedido
   
   # Ahora pedir funcionalidad relacionada
   # Función para actualizar estado de pedido con validaciones de negocio
   ```

---

## 💬 **Problemas con Copilot Chat**

### ❌ **Chat no responde o da errores**

#### **Soluciones:**
```bash
# 1. Reiniciar chat
Ctrl+I > Cerrar panel > Ctrl+I nuevamente

# 2. Limpiar historial
En el panel de chat > Icono de papelera > "Clear Chat"

# 3. Verificar conexión
# El chat requiere conexión más estable que autocompletado
```

### 🤖 **Chat da respuestas confusas**

#### **Mejores prácticas para prompts de chat:**

**✅ Prompts efectivos:**
```
❌ "Arregla esto"
✅ "/fix Este código tiene un problema de performance en el loop. La complejidad es O(n²) y necesito optimizarlo a O(n log n)"

❌ "Explica el código"  
✅ "/explain Explica este algoritmo de ordenamiento como si fuera para un desarrollador junior. Incluye la complejidad temporal y casos de uso."

❌ "Haz tests"
✅ "/tests Genera tests unitarios con pytest para esta clase. Incluye casos happy path, edge cases (valores límite) y manejo de errores."
```

#### **Estructura de prompts efectivos:**
```
[COMANDO] [CONTEXTO ESPECÍFICO] [REQUERIMIENTOS TÉCNICOS] [NIVEL DE DETALLE]

Ejemplos:
"/fix este endpoint de FastAPI que falla con requests grandes, optimízalo para manejar hasta 10MB de payload"

"/doc esta función de machine learning, incluye ejemplos de uso y explica los parámetros matemáticos"

"/explain este patrón Observer implementado en Python, compáralo con alternativas modernas"
```

---

## 🎯 **Problemas de Workflow**

### 😵 **"No sé qué preguntar a Copilot"**

#### **Estrategias para diferentes situaciones:**

**🎯 Cuando empiezas un proyecto nuevo:**
```
"Diseña la arquitectura de [tipo de aplicación] usando [tecnologías]. 
Incluye estructura de carpetas, patrones principales y configuración básica."
```

**🐛 Cuando tienes un bug:**
```
"/fix Este código debería [comportamiento esperado] pero está [comportamiento actual]. 
El error ocurre cuando [condiciones específicas]."
```

**⚡ Cuando necesitas optimizar:**
```
"Este código es lento porque [razón específica]. 
¿Puedes optimizarlo usando [técnica específica] manteniendo la misma funcionalidad?"
```

**📚 Cuando no entiendes código:**
```
"/explain Este código paso a paso. ¿Por qué se eligió esta implementación? 
¿Hay alternativas más simples?"
```

### 🔄 **"Las sugerencias no mejoran"**

#### **Técnicas de iteración:**

1. **Refinamiento progresivo:**
   ```python
   # Iteración 1: Básico
   # Función para calcular descuento
   
   # Iteración 2: Más específico  
   # Función para calcular descuento por volumen con escalas progresivas
   
   # Iteración 3: Muy específico
   # Función para calcular descuento por volumen (5% >100, 10% >500, 15% >1000 unidades)
   ```

2. **Cambio de enfoque:**
   ```python
   # Si no funciona el enfoque funcional, prueba OOP
   # Si el prompt directo no funciona, usa ejemplos
   # Si el contexto local no ayuda, agrega imports específicos
   ```

3. **Usar ejemplos en prompts:**
   ```python
   # Función que sigue este patrón:
   # validate_user("juan@email.com") -> True
   # validate_user("invalid-email") -> False  
   # validate_user(None) -> False
   def validate_user(email):
   ```

---

## 🛠️ **Debugging de Prompts**

### 🔍 **Análisis de por qué un prompt no funciona**

#### **Checklist de diagnóstico:**

**📝 Claridad del prompt:**
- [ ] ¿Es específico o muy genérico?
- [ ] ¿Incluye el contexto técnico necesario?
- [ ] ¿Especifica el formato de salida esperado?

**🎯 Contexto del código:**
- [ ] ¿Hay imports relevantes en el archivo?
- [ ] ¿Los nombres de variables son descriptivos?
- [ ] ¿El código previo da pistas sobre el dominio?

**⚙️ Configuración técnica:**
- [ ] ¿El lenguaje está detectado correctamente?
- [ ] ¿Hay conflictos con otras extensiones?
- [ ] ¿El archivo es muy largo (>1000 líneas)?

#### **Técnicas de debugging:**

**1. Aislamiento:**
```python
# Prueba el mismo prompt en un archivo nuevo y simple
# ¿Funciona mejor sin el contexto complejo?
```

**2. Simplificación:**
```python
# Divide el prompt complejo en partes más pequeñas
# En lugar de "Crea un sistema completo...", 
# pide primero "Crea la clase base..."
```

**3. Variación:**
```python
# Prueba diferentes formas de decir lo mismo
# "función que calcule" vs "implementar cálculo" vs "algoritmo para calcular"
```

---

## 🆘 **Recursos de Ayuda**

### 💬 **Canales de Soporte**

#### **Slack del Workshop:**
- **Canal**: `#latam-ai-masterclass`
- **Qué compartir**: 
  - ✅ Prompts que funcionaron bien
  - ✅ Problemas específicos con código
  - ✅ Configuraciones que mejoraron performance
  - ✅ Descubrimientos interesantes

#### **Comunidades Online:**
- **GitHub Discussions**: [github/copilot-feedback](https://github.com/github/copilot-feedback)
- **Reddit**: r/github, r/vscode
- **Stack Overflow**: Tag `[github-copilot]`

### 📚 **Documentación de Referencia**

#### **Oficial:**
- [GitHub Copilot Docs](https://docs.github.com/copilot)
- [VS Code Copilot Guide](https://code.visualstudio.com/docs/copilot/overview)  
- [Copilot Troubleshooting](https://docs.github.com/copilot/troubleshooting-github-copilot)

#### **Técnica:**
- [Keyboard Shortcuts](https://docs.github.com/copilot/using-github-copilot/keyboard-shortcuts-for-github-copilot)
- [Best Practices](https://docs.github.com/copilot/using-github-copilot/best-practices-for-using-github-copilot)

---

## 📊 **Autoevaluación y Mejora**

### 🎯 **Preguntas para reflexión cuando algo no funciona:**

1. **¿Está el problema en mi prompt o en la configuración?**
2. **¿He probado diferentes enfoques para el mismo problema?**
3. **¿Estoy proporcionando suficiente contexto?**
4. **¿Las expectativas son realistas para lo que Copilot puede hacer?**
5. **¿He consultado la documentación oficial?**

### 📈 **Indicadores de que vas por buen camino:**

- ✅ Aceptas más sugerencias que rechazas
- ✅ Los prompts se vuelven más específicos con la práctica  
- ✅ Identificas rápidamente cuándo una sugerencia es incorrecta
- ✅ Usas Copilot Chat para explicaciones y debugging
- ✅ Mantienes el balance entre IA y conocimiento propio

---

## 🎯 **Plan de Acción Personal**

### 📋 **Para cuando te atasques:**

**Inmediato (próximos 5 minutos):**
1. Parar y respirar - no frustrarse
2. Revisar este troubleshooting guide
3. Probar las 3 primeras soluciones técnicas

**Corto plazo (próxima hora):**
1. Preguntar en Slack del workshop
2. Consultar documentación oficial
3. Probar enfoque completamente diferente

**Mediano plazo (próximos días):**
1. Practicar con proyectos más simples
2. Refinar técnicas de prompting
3. Compartir aprendizajes con el equipo

---

> 🌟 **Recuerda**: Cada problema es una oportunidad de aprender. La maestría en Copilot viene con la práctica y la experimentación constante. ¡No te rindas!