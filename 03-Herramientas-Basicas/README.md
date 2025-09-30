# 🛠️ Herramientas Básicas - Configuración Avanzada

Optimiza tu entorno de desarrollo para sacar el máximo provecho de GitHub Copilot con configuraciones profesionales y herramientas complementarias.

## 📚 **Contenido del Módulo**

### **🎯 Objetivos**
- Configurar VS Code de forma óptima para Copilot
- Dominar shortcuts y comandos avanzados
- Integrar herramientas complementarias
- Establecer workflow eficiente de desarrollo
- Troubleshoot problemas comunes

### **📋 Archivos en este Módulo**

| **Archivo** | **Descripción** | **Uso** |
|------------|----------------|---------|
| `settings_recomendados.json` | Configuración completa de VS Code | Copiar a tu settings |
| `setup_y_configuracion.md` | Guía detallada de configuración | Seguir paso a paso |
| `test_setup.py` | Script para verificar instalación | Ejecutar para testing |

---

## ⚙️ **Configuración Profesional**

### **1. 🎛️ Settings Optimizados**

El archivo `settings_recomendados.json` incluye:

```json
{
  // 🚀 Copilot Core
  "github.copilot.enable": "*",
  "github.copilot.advanced": { 
    "inlineSuggestEnable": true,
    "length": 500
  },
  
  // 💡 Editor Optimizations  
  "editor.inlineSuggest.enabled": true,
  "editor.acceptSuggestionOnEnter": "on",
  "editor.tabCompletion": "on",
  
  // 🎨 UI Enhancements
  "workbench.colorTheme": "GitHub Dark",
  "editor.fontFamily": "Fira Code, Consolas, monospace",
  "editor.fontLigatures": true
}
```

### **2. 🎯 Shortcuts Esenciales**

```json
// Agregar a keybindings.json
[
  {
    "key": "ctrl+shift+a",
    "command": "github.copilot.generate"
  },
  {
    "key": "alt+c",
    "command": "github.copilot.acceptSuggestion"
  },
  {
    "key": "ctrl+alt+i",
    "command": "github.copilot.openChat"
  }
]
```

---

## 🔧 **Herramientas Complementarias**

### **Extensions Pack Recomendado**

#### **🚀 Core Copilot**
- `GitHub.copilot` - Extensión principal
- `GitHub.copilot-chat` - Chat interactivo
- `GitHub.copilot-labs` - Funciones experimentales

#### **🎨 UI/UX Enhancements**
- `PKief.material-icon-theme` - Iconos mejorados
- `oderwat.indent-rainbow` - Identación visual
- `usernamehw.errorlens` - Errores inline

#### **⚡ Productivity Boosters**
- `ms-vscode.vscode-typescript-next` - TypeScript avanzado
- `ms-python.python` - Python completo
- `bradlc.vscode-tailwindcss` - Tailwind CSS
- `esbenp.prettier-vscode` - Code formatting

### **🔨 Setup Automático**

```bash
# Instalar extensiones recomendadas (ejecutar en terminal)
code --install-extension GitHub.copilot
code --install-extension GitHub.copilot-chat
code --install-extension PKief.material-icon-theme
code --install-extension oderwat.indent-rainbow
code --install-extension usernamehw.errorlens
code --install-extension ms-python.python
code --install-extension esbenp.prettier-vscode
```

---

## 🚀 **Workflow Optimizado**

### **📋 Rutina Diaria Recomendada**

#### **🌅 Al Iniciar Sesión:**
1. **Verificar** estado Copilot (ícono en status bar)
2. **Ejecutar** `test_setup.py` si hay problemas
3. **Revisar** configuración si cambió proyecto
4. **Actualizar** extensiones si hay notificaciones

#### **💻 Durante Desarrollo:**
1. **Usar** comentarios descriptivos como prompts
2. **Aceptar/rechazar** sugerencias conscientemente
3. **Alternar** entre sugerencias con Alt + [ / ]
4. **Consultar** Chat para explicaciones complejas

#### **🌆 Al Finalizar:**
1. **Revisar** código generado por IA
2. **Documentar** prompts efectivos encontrados
3. **Actualizar** configuración personal si es necesario

### **🎯 Comandos de Productividad**

#### **Command Palette (Ctrl+Shift+P)**
```
- "Copilot: Generate Code Completions"
- "Copilot: Open Chat"  
- "Copilot: Toggle Copilot"
- "Copilot: Reset Copilot"
- "Developer: Reload Window" (si hay problemas)
```

#### **Chat Commands Avanzados**
```
/explain - Explicar código seleccionado
/fix - Sugerir correcciones
/tests - Generar tests unitarios
/doc - Generar documentación
/optimize - Optimizar performance
/refactor - Refactorizar código
```

---

## 🔍 **Troubleshooting Avanzado**

### **❌ Problemas Comunes y Soluciones**

#### **Copilot No Aparece:**
```bash
# 1. Verificar autenticación
Ctrl+Shift+P → "GitHub Copilot: Sign In"

# 2. Reinstalar extensión
code --uninstall-extension GitHub.copilot
code --install-extension GitHub.copilot

# 3. Reset configuración
Ctrl+Shift+P → "Developer: Reload Window"
```

#### **Sugerencias Irrelevantes:**
```json
// Ajustar configuración de IA
{
  "github.copilot.advanced": {
    "length": 300,        // Reducir longitud
    "temperature": 0.1,   // Más conservador
    "top_p": 0.1         // Menos creativo
  }
}
```

#### **Performance Lenta:**
```json
// Optimizar para velocidad
{
  "github.copilot.advanced": {
    "inlineSuggestEnable": true,
    "length": 200
  },
  "editor.suggest.maxVisibleSuggestions": 5
}
```

---

## 🧪 **Testing y Validación**

### **Usar `test_setup.py`**

Este script verifica que todo esté funcionando correctamente:

```python
# Ejecutar en terminal:
python test_setup.py

# Debería mostrar:
# ✅ Copilot: Activo
# ✅ Chat: Disponible  
# ✅ Extensions: Instaladas
# ✅ Settings: Configurados
```

### **Tests Manuales**

#### **Test 1: Autocompletado Básico**
```python
# Escribir esto y esperar sugerencias:
def calcular_
```

#### **Test 2: Chat Funcional**
```
1. Presionar Ctrl+Shift+I
2. Escribir: "Hola, ¿funcionas?"
3. Debería responder el chat
```

#### **Test 3: Comandos Avanzados**
```
1. Seleccionar código
2. Ctrl+Shift+P → "Copilot: Explain"
3. Debería generar explicación
```

---

## 📊 **Configuración por Proyecto**

### **Workspace Settings**

```json
// .vscode/settings.json en tu proyecto
{
  "github.copilot.enable": {
    "*": true,
    "markdown": true,
    "yaml": true,
    "plaintext": false
  },
  
  // Configuración específica del proyecto
  "[python]": {
    "editor.defaultFormatter": "ms-python.black-formatter",
    "github.copilot.enable": true
  },
  
  "[javascript]": {
    "editor.defaultFormatter": "esbenp.prettier-vscode",
    "github.copilot.enable": true
  }
}
```

### **Extensiones por Proyecto**

```json
// .vscode/extensions.json
{
  "recommendations": [
    "GitHub.copilot",
    "GitHub.copilot-chat",
    "ms-python.python",
    "ms-vscode.vscode-typescript-next"
  ]
}
```

---

## 📈 **Métricas y Monitoreo**

### **Cómo Medir Efectividad:**

#### **Métricas Personales:**
- **% Sugerencias aceptadas**: Objetivo >60%
- **Velocidad de desarrollo**: Comparar antes/después
- **Calidad de código**: Menos errores, más tests
- **Aprendizaje**: Nuevos patrones descubiertos

#### **Herramientas de Monitoreo:**
- **GitHub Copilot Dashboard**: Estadísticas de uso
- **VS Code Metrics**: Time tracking extensions
- **Git Stats**: Commits, lines of code generadas

---

## 🎓 **Checklist de Dominio**

### **Configuración Completa:**
- [ ] Settings.json optimizado instalado
- [ ] Extensiones recomendadas instaladas
- [ ] Shortcuts personalizados configurados
- [ ] Test de funcionamiento exitoso
- [ ] Workflow diario establecido

### **Uso Avanzado:**
- [ ] Dominio de todos los comandos de chat
- [ ] Troubleshooting independiente
- [ ] Configuración por proyecto
- [ ] Métricas de productividad monitoreadas

---

## ➡️ **Siguiente Paso**

Con tu entorno optimizado, es hora de aplicar todo en práctica intensiva.

**Continúa con**: [04-Workshop-Morning](../04-Workshop-Morning/README.md)

---

> 💡 **Pro Tip**: Una configuración bien optimizada puede **duplicar** tu productividad con Copilot. Invierte tiempo en este setup y cosecharás beneficios durante meses.