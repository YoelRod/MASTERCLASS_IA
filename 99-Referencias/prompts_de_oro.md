# 🔥 Prompts de Oro - Colección de Prompts Efectivos

> *"Cuanto más lo usas, más formas encuentras de sacarle provecho."*

## 🎯 **Introducción**
Esta es una colección curada de prompts que han demostrado ser especialmente efectivos durante la masterclass. Úsalos como referencia y punto de partida para tus propios prompts.

---

## 🚀 **Prompts para Desarrollo General**

### 📝 **Creación de Funciones**

#### **Función Completa con Documentación:**
```python
# Función para [propósito específico] que:
# - Recibe: [parámetros con tipos]
# - Valida: [validaciones necesarias]  
# - Procesa: [lógica principal]
# - Retorna: [tipo y descripción del resultado]
# - Maneja errores: [excepciones posibles]
# Ejemplo de uso: [caso concreto]

def nombre_descriptivo():
```

#### **Función con Casos Edge:**
```python
# Función que [propósito] considerando estos casos especiales:
# - Input vacío o None: [comportamiento]
# - Input inválido: [validación y error]
# - Casos límite: [valores mínimos/máximos]
# - Performance: optimizada para [escenario]

def funcion_robusta():
```

### 🏗️ **Arquitectura y Clases**

#### **Clase con Patrones de Diseño:**
```python
# Clase [Nombre] que implementa [patrón específico: Singleton/Factory/Observer]
# Responsabilidades:
# - [responsabilidad 1]
# - [responsabilidad 2]  
# - [responsabilidad 3]
# Sigue principios SOLID, especialmente [principio específico]
# Relaciones: [con otras clases del sistema]

class ClaseEjemplo:
```

#### **Sistema Completo:**
```python
# Sistema de [dominio] con arquitectura en capas:
# - Models: [entidades principales]
# - Services: [lógica de negocio]  
# - Controllers: [API endpoints]
# - Repositories: [acceso a datos]
# Usar [framework específico] con [patrones específicos]
```

---

## 💬 **Prompts para Copilot Chat**

### 🔍 **Análisis y Explicación**

#### **Explicación Detallada:**
```
/explain Este código paso a paso para un desarrollador [nivel: junior/senior]. 
Incluye:
- Qué hace cada parte
- Por qué se eligió esta implementación  
- Complejidad temporal y espacial
- Posibles mejoras o alternativas
- Casos de uso típicos
```

#### **Análisis de Arquitectura:**
```
Analiza esta arquitectura de código:
- ¿Sigue buenas prácticas?
- ¿Hay violaciones de principios SOLID?
- ¿Qué patrones de diseño identifica?
- ¿Cómo se podría mejorar?
- ¿Hay problemas de acoplamiento?
```

### 🔧 **Refactoring**

#### **Refactoring Específico:**
```
Refactoriza este código aplicando [principio específico: DRY/SOLID/Clean Code].
Objetivos:
- Mejorar [aspecto: legibilidad/performance/mantenibilidad]
- Reducir [problema: acoplamiento/complejidad/duplicación]
- Mantener [restricción: funcionalidad/interfaces/compatibilidad]
- Usar [patrones: Strategy/Factory/Dependency Injection]
```

#### **Optimización de Performance:**
```
/fix Este código tiene problemas de performance:
- Actual: [problema específico: O(n²), memoria alta, etc.]
- Objetivo: [meta de performance]
- Restricciones: [limitaciones del sistema]
- Mantener: [funcionalidad que no puede cambiar]
```

### 🧪 **Testing**

#### **Tests Comprensivos:**
```
/tests Genera tests unitarios completos para [componente] usando [framework].
Incluir:
- Happy path: [casos normales esperados]
- Edge cases: [valores límite, casos especiales]
- Error handling: [excepciones y validaciones]
- Mocking: [dependencias externas]
- Performance tests: [si aplica]
Cobertura objetivo: >90%
```

#### **Tests de Integración:**
```
/tests Crea tests de integración para este [sistema/API/componente].
Escenarios:
- Flujo completo de [proceso de negocio]
- Interacción entre [componentes específicos]
- Manejo de errores en [situaciones reales]
- Configuración de [datos de prueba/mocks/fixtures]
```

---

## 🌐 **Prompts por Tecnología**

### 🐍 **Python Específico**

#### **FastAPI/Flask:**
```python
# API REST para [dominio] usando FastAPI con:
# - Autenticación JWT
# - Validación Pydantic  
# - Documentación OpenAPI automática
# - Manejo de errores HTTP estándar
# - Rate limiting y CORS
# - Logging estructurado

from fastapi import FastAPI, HTTPException, Depends
from pydantic import BaseModel
```

#### **Data Science:**
```python
# Análisis de datos de [dominio] usando pandas/numpy:
# - Carga desde [fuente: CSV/DB/API]
# - Limpieza: [problemas específicos]
# - Transformaciones: [cálculos necesarios]  
# - Visualización: [tipo de gráficos]
# - Export a [formato de salida]

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
```

#### **Machine Learning:**
```python
# Modelo de [tipo: clasificación/regresión] para [problema específico]:
# - Features: [variables independientes]
# - Target: [variable objetivo]
# - Algoritmo: [sugerencia o abierto]
# - Métricas: [precisión, recall, F1, etc.]
# - Validación cruzada y tuning de hiperparámetros

from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score
```

### ⚛️ **React/JavaScript:**

#### **Componente React:**
```javascript
// Componente React [NombreComponente] que:
// - Recibe props: [tipo y descripción]
// - Maneja estado local: [estados necesarios]
// - Integra con: [APIs/contexts/hooks]
// - Responsivo y accesible (WCAG 2.1)
// - TypeScript con interfaces claras

interface Props {
  // Definir props aquí
}

const ComponenteEjemplo: React.FC<Props> = () => {
```

#### **Custom Hook:**
```javascript
// Custom hook para [funcionalidad específica] que:
// - Maneja [lógica de negocio]
// - Incluye loading/error states
// - Memoización para performance
// - Cleanup en useEffect
// - TypeScript tipado

const useCustomHook = () => {
```

### 🗄️ **Base de Datos**

#### **SQL Queries:**
```sql
-- Query para [propósito específico] que:
-- - Une tablas: [relaciones]
-- - Filtra por: [condiciones]
-- - Agrupa por: [campos]
-- - Optimizada con índices apropiados
-- - Maneja casos NULL correctamente

SELECT 
-- Copilot completará aquí
```

#### **Schema Design:**
```sql
-- Diseño de base de datos para [dominio] con:
-- - Normalización hasta 3NF
-- - Índices para queries frecuentes  
-- - Constraints de integridad
-- - Auditoría (created_at, updated_at)
-- - Soft deletes si aplica

CREATE TABLE tabla_ejemplo (
```

---

## 🎯 **Prompts para Situaciones Específicas**

### 🐛 **Debugging**

#### **Bug Complejo:**
```
/fix Hay un bug en este código:
Síntomas: [comportamiento observado]
Esperado: [comportamiento correcto]
Ocurre cuando: [condiciones específicas]
Error message: [si hay mensaje de error]
Environment: [versiones, OS, etc.]
Ya probé: [soluciones intentadas]
```

#### **Error de Performance:**
```
/fix Este código es lento:
Métrica actual: [tiempo/memoria específicos]
Objetivo: [meta de performance]
Profiling muestra: [bottlenecks identificados]
Datos de entrada típicos: [tamaño y tipo]
Restricciones: [no se puede cambiar X]
```

### 📚 **Documentación**

#### **Documentación de API:**
```
/doc Genera documentación completa para esta API:
- Descripción de cada endpoint
- Parámetros con tipos y validaciones
- Ejemplos de request/response  
- Códigos de error posibles
- Autenticación requerida
- Rate limits y consideraciones
```

#### **README Completo:**
```
/doc Crea README.md profesional para este proyecto:
- Descripción clara del propósito
- Instrucciones de instalación paso a paso
- Ejemplos de uso básico y avanzado
- Configuración de environment
- Troubleshooting común
- Contribution guidelines
```

### 🔒 **Seguridad**

#### **Security Review:**
```
Revisa este código buscando vulnerabilidades de seguridad:
- Inyección SQL/XSS/CSRF
- Validación de inputs
- Autenticación/autorización
- Exposición de datos sensibles
- Rate limiting
- HTTPS/encryption
Sugiere fixes específicos para cada issue.
```

#### **Implementación Segura:**
```
# Implementa [funcionalidad] siguiendo mejores prácticas de seguridad:
# - Input validation y sanitización
# - Principio de menor privilegio  
# - Manejo seguro de credenciales
# - Logging de eventos de seguridad
# - Error messages que no expongan información
```

---

## 🎨 **Prompts Creativos y Avanzados**

### 🧠 **Problem Solving**

#### **Múltiples Enfoques:**
```
Para resolver [problema específico], muéstrame 3 enfoques diferentes:
1. Enfoque simple y directo
2. Enfoque optimizado para performance  
3. Enfoque escalable para producción

Para cada uno explica pros/cons y cuándo usarlo.
```

#### **Architecture Decision:**
```
Necesito elegir entre [opción A] vs [opción B] para [contexto específico].
Analiza:
- Performance implications
- Maintainability
- Scalability  
- Team expertise required
- Long-term costs
- Risk factors
Recomienda la mejor opción con justificación.
```

### 🚀 **Innovación**

#### **Mejoras Proactivas:**
```
Analiza este código funcionando correctamente y sugiere:
- Optimizaciones de performance no obvias
- Mejoras de UX/DX
- Funcionalidades adicionales valiosas
- Refactorings que simplifiquen mantenimiento
- Oportunidades para aplicar nuevos patrones
```

#### **Modernización:**
```
Este código funciona pero usa patrones/tecnologías antiguas.
¿Cómo lo modernizarías usando:
- [Tecnologías actuales específicas]
- Mejores prácticas contemporáneas
- Nuevos patrones de diseño
- Tools de desarrollo modernas
Mantén compatibilidad con [restricciones].
```

---

## 📊 **Templates por Casos de Uso**

### 🎯 **Startup/MVP**

```
Necesito un MVP para [idea de producto] que:
- Resuelve [problema específico] para [usuario target]
- Core features: [3-5 funcionalidades esenciales]
- Tech stack simple pero escalable
- Tiempo de desarrollo: [timeframe]
- Budget constraints: [limitaciones]
- Must haves vs nice to haves claramente definidos
```

### 🏢 **Enterprise**

```
Diseña solución enterprise para [dominio] considerando:
- Escalabilidad: [usuarios/transacciones esperadas]
- Seguridad: [compliance requirements]
- Integración: [sistemas existentes]
- Mantenibilidad: [equipo de desarrollo]
- Monitoring y observability
- Disaster recovery
- Multi-tenant si aplica
```

### 🔬 **Research/Proof of Concept**

```
Crear PoC para validar [hipótesis/tecnología] que:
- Demuestre [capability específica]
- Métricas de éxito: [KPIs medibles]
- Tiempo limitado: [duración del PoC]
- Riesgos a validar: [assumptions críticas]
- Criterios para go/no-go decision
```

---

## 🏆 **Prompts de Oro por Categoría**

### 🥇 **Más Efectivos para Beginners**

1. **Función con ejemplo:** `# Función que hace X. Ejemplo: funcion(input) -> output`
2. **Clase simple:** `# Clase para representar [concepto] con atributos: [lista]`
3. **Fix básico:** `/fix Este código tiene un error. [Descripción del problema]`

### 🥈 **Más Efectivos para Intermediate**

1. **Refactoring:** `Refactoriza aplicando [principio específico] manteniendo [restricción]`
2. **Testing:** `/tests Genera tests que cubran [escenarios específicos]`
3. **Architecture:** `Diseña [componente] que interactúe con [otros componentes]`

### 🥉 **Más Efectivos para Advanced**

1. **Performance:** `Optimiza considerando [métricas] y restricciones [limitaciones]`
2. **Security:** `Implementa [funcionalidad] siguiendo [estándares de seguridad]`
3. **Scalability:** `Diseña para escalar a [nivel] manteniendo [características]`

---

## 💡 **Tips para Crear Tus Propios Prompts de Oro**

### ✅ **Características de Prompts Exitosos:**

1. **Específicos**: Detalles concretos vs. descripciones genéricas
2. **Contextuales**: Incluyen información relevante del dominio
3. **Estructurados**: Organizados en secciones claras
4. **Accionables**: Proveen información suficiente para implementar
5. **Verificables**: Incluyen criterios de éxito

### 🔄 **Proceso de Refinamiento:**

1. **Empezar simple**: Prompt básico funcional
2. **Agregar contexto**: Detalles técnicos relevantes
3. **Especificar formato**: Cómo debe verse la salida
4. **Incluir restricciones**: Limitaciones y requerimientos
5. **Testear y refinar**: Iterar basándose en resultados

---

> 💎 **Recuerda**: Los mejores prompts son aquellos que puedes reutilizar y adaptar. Guarda los que funcionen bien y compártelos con tu equipo.