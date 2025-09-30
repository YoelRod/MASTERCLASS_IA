# 🏆 Workshop Vespertino - Proyecto Avanzado

## 🎯 **Objetivos (15:30 - 16:30)**
- Integrar todas las técnicas aprendidas
- Desarrollar un proyecto más complejo y realista
- Usar Copilot Chat extensivamente para arquitectura y debugging
- Implementar mejores prácticas de desarrollo

---

## 🚀 **Proyecto: API REST para E-commerce**

### 📋 **Descripción del Proyecto:**
Construir una API REST completa para un sistema de e-commerce usando FastAPI, con autenticación, base de datos, y testing automatizado.

### 🎯 **Características Principales:**
- 👤 **Autenticación**: Login/registro con JWT
- 📦 **Productos**: CRUD completo con categorías
- 🛒 **Carrito**: Agregar/quitar productos
- 💳 **Órdenes**: Procesar compras
- 🔍 **Búsqueda**: Filtros avanzados
- 📊 **Analytics**: Reportes básicos

### 🏗️ **Stack Tecnológico:**
- **Backend**: FastAPI + SQLAlchemy
- **Base de datos**: SQLite (desarrollo)
- **Autenticación**: JWT tokens
- **Testing**: pytest + httpx
- **Documentación**: OpenAPI automática

---

## 📐 **Fase 1: Arquitectura y Setup (20 minutos)**

### 🧠 **Prompt inicial para arquitectura:**

```
"Diseña la arquitectura completa de una API REST para e-commerce con FastAPI. 
Necesito:

1. Modelos de datos (User, Product, Category, Cart, Order)
2. Estructura de carpetas siguiendo buenas prácticas
3. Configuración de base de datos con SQLAlchemy
4. Sistema de autenticación JWT
5. Endpoints principales con documentación OpenAPI
6. Configuración para testing

Usa principios de Clean Architecture y separa bien las responsabilidades."
```

### 📁 **Estructura esperada:**
```
ecommerce_api/
├── app/
│   ├── __init__.py
│   ├── main.py                 # FastAPI app
│   ├── core/
│   │   ├── config.py          # Configuración
│   │   ├── security.py        # JWT y auth
│   │   └── database.py        # DB connection
│   ├── models/
│   │   ├── user.py            # User model
│   │   ├── product.py         # Product model
│   │   ├── cart.py            # Cart model
│   │   └── order.py           # Order model
│   ├── schemas/
│   │   ├── user.py            # Pydantic schemas
│   │   ├── product.py
│   │   └── order.py
│   ├── api/
│   │   ├── deps.py            # Dependencies
│   │   └── v1/
│   │       ├── auth.py        # Auth endpoints
│   │       ├── products.py    # Product endpoints
│   │       ├── cart.py        # Cart endpoints
│   │       └── orders.py      # Order endpoints
│   └── services/
│       ├── auth_service.py    # Business logic
│       ├── product_service.py
│       └── order_service.py
├── tests/
├── requirements.txt
└── README.md
```

---

## 🔧 **Fase 2: Implementación Core (30 minutos)**

### 📊 **Ejercicio 2.1: Modelos de Datos**

**Archivo:** `app/models/user.py`

```python
# Crear modelo User con SQLAlchemy que incluya:
# - id: Primary key
# - email: único, índice
# - username: único
# - hashed_password: string
# - full_name: opcional  
# - is_active: boolean default True
# - is_admin: boolean default False
# - created_at: timestamp automático
#
# Relaciones:
# - orders: One-to-many con Order
# - cart_items: One-to-many con CartItem
```

**Archivo:** `app/models/product.py`

```python
# Crear modelos Product y Category con SQLAlchemy:
#
# Category:
# - id, name, description
# 
# Product: 
# - id, name, description, price, stock
# - category_id: Foreign Key a Category
# - image_url: opcional
# - is_active: boolean
# - created_at, updated_at: timestamps
#
# Relaciones apropiadas entre Category y Product
```

### 🔐 **Ejercicio 2.2: Autenticación**

**Archivo:** `app/core/security.py`

```python
# Implementar sistema de autenticación JWT completo:
# - create_access_token(): generar JWT
# - verify_password(): comparar contraseñas
# - get_password_hash(): hashear contraseñas  
# - decode_token(): validar JWT
# - get_current_user(): dependency para proteger endpoints
#
# Usar passlib para hashing y python-jose para JWT
```

### 🌐 **Ejercicio 2.3: Endpoints Principales**

**Archivo:** `app/api/v1/auth.py`

```python
# Crear endpoints de autenticación:
# POST /auth/register - Registrar nuevo usuario
# POST /auth/login - Login (retorna JWT)
# GET /auth/me - Info del usuario actual (protegido)
# PUT /auth/profile - Actualizar perfil (protegido)
#
# Usar Pydantic schemas para validación
# Incluir manejo de errores HTTP apropiados
```

**Archivo:** `app/api/v1/products.py`

```python
# Crear CRUD completo para productos:
# GET /products - Listar productos (con filtros y paginación)
# GET /products/{id} - Obtener producto específico
# POST /products - Crear producto (admin only)
# PUT /products/{id} - Actualizar producto (admin only)  
# DELETE /products/{id} - Eliminar producto (admin only)
# GET /products/search - Búsqueda avanzada
#
# Incluir filtros por: categoría, rango de precio, disponibilidad
```

---

## 🧪 **Fase 3: Testing y Validación (20 minutos)**

### 🔍 **Ejercicio 3.1: Tests de API**

**Prompt para Copilot Chat:**
```
/tests Genera tests completos para la API de e-commerce usando pytest y httpx. 

Incluye tests para:
1. Autenticación (registro, login, acceso protegido)
2. CRUD de productos (con permisos admin)
3. Operaciones de carrito
4. Flujo completo de orden
5. Casos de error (401, 403, 404, 422)
6. Validación de datos con esquemas Pydantic

Usa fixtures para datos de prueba y mocking cuando sea necesario.
```

### 🛠️ **Ejercicio 3.2: Testing Manual**

**Escenarios de prueba:**

1. **Flujo de usuario completo:**
   - Registrar usuario nuevo
   - Login y obtener token
   - Buscar productos
   - Agregar productos al carrito
   - Crear orden
   - Ver historial de órdenes

2. **Flujo de administrador:**
   - Login como admin
   - Crear categoría nueva
   - Agregar productos
   - Actualizar stock
   - Ver reportes

---

## 🚀 **Fase 4: Características Avanzadas (25 minutos)**

### 🎯 **Desafíos por Nivel:**

#### **Nivel 1: Funcionalidades Core**
```python
# Implementar carrito de compras completo:
# - Agregar/quitar productos
# - Actualizar cantidades
# - Calcular totales automáticamente
# - Persistir entre sesiones
```

#### **Nivel 2: Business Logic**
```python
# Sistema de órdenes avanzado:
# - Estados de orden (pending, processing, shipped, delivered)
# - Validación de stock antes de comprar
# - Cálculo de descuentos y promociones
# - Historial de cambios de estado
```

#### **Nivel 3: Analytics y Reporting**
```python
# Dashboard de analytics:
# - Productos más vendidos
# - Ingresos por período
# - Usuarios más activos
# - Análisis de conversión
```

### 💬 **Usar Copilot Chat para:**

#### **Optimización de Performance:**
```
"Esta consulta de productos con filtros es lenta. ¿Puedes optimizarla con índices de base de datos y queries más eficientes?"
```

#### **Arquitectura:**
```
"¿Cómo implementarías un sistema de cache para esta API? Considera Redis y estrategias de invalidación."
```

#### **Seguridad:**
```
"Revisa estos endpoints y sugiere mejoras de seguridad. ¿Falta alguna validación o autorización?"
```

---

## 🎬 **Fase 5: Deploy y Documentación (10 minutos)**

### 🐳 **Dockerización**

**Prompt para Copilot:**
```python
# Crear Dockerfile para la aplicación FastAPI
# Incluir:
# - Base image de Python 3.11
# - Instalación de dependencias  
# - Configuración de variables de entorno
# - Exposición del puerto 8000
# - Comando para ejecutar con uvicorn
#
# También crear docker-compose.yml con:
# - Servicio de la API
# - Base de datos PostgreSQL
# - Redis para cache
# - Network configuration
```

### 📚 **Documentación Automática**

**Mejorar documentación OpenAPI:**
```python
# Configurar FastAPI para generar documentación rica:
# - Títulos y descripciones detalladas
# - Ejemplos de requests/responses  
# - Tags para agrupar endpoints
# - Información de contacto y licencia
# - Configuración de seguridad (JWT)
```

---

## 📊 **Evaluación Final**

### ✅ **Criterios de Éxito Técnico:**

**Funcionalidad:**
- [ ] 🔐 Autenticación JWT funcional
- [ ] 📦 CRUD completo de productos
- [ ] 🛒 Sistema de carrito operativo
- [ ] 💳 Procesamiento de órdenes
- [ ] 🔍 Búsqueda con filtros
- [ ] 🧪 Tests con >80% cobertura

**Calidad de Código:**
- [ ] 🏗️ Arquitectura bien estructurada
- [ ] 📝 Código generado principalmente por Copilot
- [ ] ⚡ Performance optimizada
- [ ] 🛡️ Seguridad implementada correctamente

### 🎯 **Criterios de Proceso:**

**Uso de Copilot:**
- [ ] 🤖 Prompts efectivos y específicos
- [ ] 💬 Copilot Chat para arquitectura y debugging
- [ ] 🔄 Iteración basada en sugerencias de IA
- [ ] 🧪 Tests generados automáticamente

**Colaboración:**
- [ ] 👥 Trabajo efectivo en equipo
- [ ] 📢 Comunicación clara de desafíos
- [ ] 🤝 Ayuda mutua entre participantes

---

## 🎪 **Demo Final (15 minutos)**

### 🎬 **Presentación por Equipo (3-4 minutos c/u):**

1. **📱 Demo en vivo**: Mostrar API funcionando
2. **🏗️ Arquitectura**: Explicar decisiones de diseño
3. **🤖 Uso de Copilot**: Destacar partes generadas por IA
4. **🚧 Desafíos**: Problemas encontrados y soluciones
5. **📈 Métricas**: Performance, cobertura de tests, etc.

### 🏆 **Criterios de Evaluación:**
- **Completitud**: ¿Cuántas características se implementaron?
- **Calidad**: ¿Qué tan bien está estructurado el código?
- **Innovación**: ¿Hay algo único o creativo?
- **Uso de Copilot**: ¿Se aprovechó efectivamente la IA?

---

## 🎓 **Reflexiones y Aprendizajes**

### 💭 **Preguntas para Reflexión:**

1. **Evolución del proceso:**
   - ¿Cómo cambió tu enfoque desde el workshop matutino?
   - ¿Qué técnicas de prompting funcionaron mejor?

2. **Colaboración con IA:**
   - ¿En qué tareas Copilot fue más/menos efectivo?
   - ¿Cómo balanceaste creatividad humana vs. sugerencias de IA?

3. **Calidad del código:**
   - ¿El código generado por Copilot requirió mucha revisión?
   - ¿Se mantuvieron las mejores prácticas?

4. **Productividad:**
   - ¿Cuánto tiempo ahorraste usando Copilot?
   - ¿Dónde invertiste el tiempo ahorrado?

### 🚀 **Próximos Pasos:**
- Identificar patrones exitosos para replicar
- Definir workflows personales con Copilot
- Planificar integración en proyectos reales

---

> 🌟 **Objetivo Final**: Salir con confianza y estrategias concretas para usar Copilot efectivamente en proyectos del mundo real.