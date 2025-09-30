# ⚙️ Instalación y Configuración de GitHub Copilot

Guía paso a paso para configurar GitHub Copilot desde cero hasta tener un entorno de desarrollo optimizado.

## 📋 **Prerrequisitos**

### **1. Cuenta GitHub Activa**
- Tener una cuenta en **GitHub.com**
- **Verificar email** de la cuenta
- **Licencia** de GitHub Copilot activa

### **2. Herramientas Base**
- **VS Code** (versión 1.74 o superior)
- **Git** instalado y configurado
- **Node.js** 16+ y **Python** 3.8+ (recomendado)

## 🚀 **Instalación Paso a Paso**

### **Paso 1: Suscribirse a GitHub Copilot**

1. Ir a [github.com/features/copilot](https://github.com/features/copilot)
2. Click en **"Start my free trial"** o **"Get GitHub Copilot"**
3. Seleccionar plan:
   - **Individual**: $10/mes
   - **Business**: $19/usuario/mes
   - **Enterprise**: Contactar ventas

### **Paso 2: Instalar Extensión en VS Code**

```bash
# Opción 1: Desde VS Code
# 1. Abrir VS Code
# 2. Ir a Extensions (Ctrl+Shift+X)
# 3. Buscar "GitHub Copilot"
# 4. Click "Install"

# Opción 2: Línea de comandos
code --install-extension GitHub.copilot
```

### **Paso 3: Extensiones Complementarias**

```bash
# Instalar extensiones recomendadas
code --install-extension GitHub.copilot-chat
code --install-extension GitHub.vscode-pull-request-github
code --install-extension ms-vscode.vscode-json
```

### **Paso 4: Autenticación**

1. **Abrir VS Code**
2. **Presionar** `Ctrl+Shift+P`
3. **Escribir**: "GitHub Copilot: Sign In"
4. **Seguir** el proceso de autenticación en browser
5. **Autorizar** VS Code en GitHub

## ⚙️ **Configuración Óptima**

### **Settings.json Recomendados**

```json
{
  // GitHub Copilot - Configuración básica
  "github.copilot.enable": {
    "*": true,
    "yaml": true,
    "plaintext": false,
    "markdown": true
  },
  
  // Sugerencias automáticas
  "github.copilot.advanced": {
    "secret_key": "default",
    "length": 500,
    "temperature": "",
    "top_p": "",
    "stop_sequences": [],
    "inlineSuggestEnable": true
  },
  
  // Editor optimizado para Copilot
  "editor.inlineSuggest.enabled": true,
  "editor.acceptSuggestionOnCommitCharacter": false,
  "editor.acceptSuggestionOnEnter": "on",
  "editor.tabCompletion": "on",
  "editor.suggest.insertMode": "insert",
  "editor.suggest.preview": true,
  
  // Chat y documentación
  "github.copilot.chat.enabled": true,
  "github.copilot.chat.welcomeMessage": "ask",
  
  // Performance
  "editor.suggest.maxVisibleSuggestions": 10,
  "editor.quickSuggestionsDelay": 0,
  "editor.suggest.localityBonus": true
}
```

### **Shortcuts Clave**

```json
// keybindings.json - Agregar estas combinaciones
[
  {
    "key": "alt+]",
    "command": "github.copilot.generate",
    "when": "editorTextFocus"
  },
  {
    "key": "alt+[",
    "command": "github.copilot.acceptSuggestion",
    "when": "editorTextFocus"
  },
  {
    "key": "ctrl+shift+i",
    "command": "github.copilot.openChat",
    "when": "editorTextFocus"
  }
]
```

## 🔧 **Verificación de Instalación**

### **Test Básico - Autocompletado**

```python
# Crear archivo test.py y escribir:
def calcular_factorial(

# Deberías ver sugerencias automáticas de Copilot
```

### **Test Chat**

```
1. Presiona Ctrl+Shift+I
2. Escribe: "Explica qué es una función recursiva"
3. Debería responder el chat de Copilot
```

### **Test Comandos**

```
1. Presiona Ctrl+Shift+P
2. Escribe: "GitHub Copilot"
3. Deberías ver comandos disponibles:
   - GitHub Copilot: Open Chat
   - GitHub Copilot: Generate Code
   - GitHub Copilot: Enable/Disable
```

## 🛠️ **Configuración por Lenguaje**

### **Python**
```json
{
  "[python]": {
    "github.copilot.enable": true,
    "editor.defaultFormatter": "ms-python.black-formatter",
    "editor.formatOnSave": true,
    "editor.codeActionsOnSave": {
      "source.organizeImports": true
    }
  }
}
```

### **JavaScript/TypeScript**
```json
{
  "[javascript]": {
    "github.copilot.enable": true,
    "editor.defaultFormatter": "esbenp.prettier-vscode"
  },
  "[typescript]": {
    "github.copilot.enable": true,
    "editor.defaultFormatter": "esbenp.prettier-vscode"
  }
}
```

### **SQL**
```json
{
  "[sql]": {
    "github.copilot.enable": true,
    "editor.formatOnSave": true
  }
}
```

## 🔍 **Troubleshooting Común**

### **Problema: Copilot No Aparece**
```bash
# Solución:
1. Verificar licencia activa en GitHub
2. Restart VS Code
3. Sign out y sign in nuevamente
4. Verificar conexión internet
```

### **Problema: Sugerencias Lentas**
```json
// Agregar a settings.json:
{
  "github.copilot.advanced": {
    "length": 300  // Reducir longitud sugerencias
  }
}
```

### **Problema: No Funciona en Archivos Específicos**
```json
// Verificar que el tipo de archivo esté habilitado:
{
  "github.copilot.enable": {
    "*": true,
    "plaintext": false,
    "markdown": true,
    "python": true
  }
}
```

## 🎯 **Configuración para Equipos**

### **Settings Compartidos (workspace)**
```json
// .vscode/settings.json en tu proyecto
{
  "github.copilot.enable": {
    "*": true,
    "yaml": true,
    "markdown": true
  },
  "editor.inlineSuggest.enabled": true,
  "github.copilot.chat.enabled": true
}
```

### **Extensiones Recomendadas**
```json
// .vscode/extensions.json
{
  "recommendations": [
    "GitHub.copilot",
    "GitHub.copilot-chat",
    "GitHub.vscode-pull-request-github"
  ]
}
```

## ✅ **Checklist Final**

- [ ] **Licencia** GitHub Copilot activa
- [ ] **Extensión** instalada en VS Code
- [ ] **Autenticación** completada
- [ ] **Settings.json** configurado
- [ ] **Shortcuts** personalizados
- [ ] **Test básico** funcionando
- [ ] **Chat** respondiendo
- [ ] **Configuración** por lenguaje

## 🚀 **Próximo Paso**

Una vez configurado, continúa con: [Primeros Pasos](./primeros_pasos.md)

---

> 💡 **Tip Pro**: Guarda tu configuración en un repositorio personal para poder replicarla fácilmente en nuevos entornos de desarrollo.