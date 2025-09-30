# 🛠️ Herramientas Básicas - VS Code + Copilot Setup

## 🎯 **Objetivos de esta sección (11:30 - 12:00)**
- Configurar VS Code para máxima productividad con Copilot
- Conocer todos los atajos de teclado esenciales
- Optimizar settings para mejores sugerencias
- Solucionar problemas comunes

---

## ⚙️ **Configuración Esencial de VS Code**

### 📝 **Settings.json recomendado**

```json
{
    // ========== GITHUB COPILOT ==========
    "github.copilot.enable": true,
    "github.copilot.editor.enableAutoCompletions": true,
    "github.copilot.editor.enableCodeActions": true,
    
    // Sugerencias más agresivas
    "editor.inlineSuggest.enabled": true,
    "editor.inlineSuggest.showToolbar": "always",
    "editor.suggestSelection": "first",
    
    // ========== PRODUCTIVIDAD ==========
    // Mostrar sugerencias más rápido
    "editor.quickSuggestionsDelay": 10,
    "editor.suggestOnTriggerCharacters": true,
    
    // Mejor visibilidad de Copilot
    "workbench.colorCustomizations": {
        "editorInlayHint.foreground": "#868686f0",
        "editorInlayHint.background": "#f0f0f000"
    },
    
    // ========== INTERFAZ ==========
    "editor.fontSize": 14,
    "editor.lineHeight": 1.6,
    "editor.minimap.enabled": true,
    "editor.wordWrap": "on",
    
    // ========== AUTOCOMPLETADO ==========
    "editor.tabCompletion": "on",
    "editor.acceptSuggestionOnCommitCharacter": true,
    "editor.acceptSuggestionOnEnter": "on"
}
```

---

## ⌨️ **Atajos de Teclado Esenciales**

### 🚀 **GitHub Copilot Shortcuts**

| Acción | Windows/Linux | macOS | Descripción |
|--------|---------------|-------|-------------|
| **Aceptar sugerencia** | `Tab` | `Tab` | Acepta la sugerencia completa |
| **Aceptar palabra** | `Ctrl+Right` | `Cmd+Right` | Acepta solo la siguiente palabra |
| **Rechazar sugerencia** | `Esc` | `Esc` | Cancela la sugerencia actual |
| **Ver alternativas** | `Ctrl+Enter` | `Cmd+Enter` | Muestra panel de sugerencias |
| **Siguiente sugerencia** | `Alt+]` | `Option+]` | Cicla a la siguiente opción |
| **Anterior sugerencia** | `Alt+[` | `Option+[` | Cicla a la anterior opción |
| **Abrir Copilot Chat** | `Ctrl+I` | `Cmd+I` | Abre el chat inline |

### ⚡ **VS Code Productivity Shortcuts**

| Acción | Windows/Linux | macOS | Uso con Copilot |
|--------|---------------|-------|-----------------|
| **Command Palette** | `Ctrl+Shift+P` | `Cmd+Shift+P` | Acceso a comandos de Copilot |
| **Quick Open** | `Ctrl+P` | `Cmd+P` | Navegar entre archivos rápido |
| **Multi-cursor** | `Ctrl+D` | `Cmd+D` | Seleccionar múltiples para editar |
| **Comentar línea** | `Ctrl+/` | `Cmd+/` | Comentarios disparan sugerencias |
| **Duplicar línea** | `Shift+Alt+Down` | `Shift+Option+Down` | Duplicar contexto |

---

## 🔧 **Extensiones Recomendadas**

### ✅ **Esenciales para Copilot**
```bash
# Instalar desde Command Palette (Ctrl+Shift+P > Extensions: Install Extensions)

GitHub.copilot                    # Copilot principal
GitHub.copilot-chat               # Copilot Chat
GitHub.copilot-labs               # Funciones experimentales (si disponible)
```

### 🎨 **Productividad Complementaria**
```bash
ms-python.python                 # Python IntelliSense
ms-vscode.vscode-typescript-next  # TypeScript avanzado  
bradlc.vscode-tailwindcss         # Para web development
ms-vscode.live-server             # Servidor local
esbenp.prettier-vscode            # Formateo de código
```

---

## 🚨 **Solución de Problemas Comunes**

### ❌ **"Copilot no sugiere nada"**

**Diagnóstico:**
1. Verificar estado en la barra inferior (debe mostrar Copilot activo)
2. Command Palette > `GitHub Copilot: Check Status`
3. Verificar autenticación: `GitHub Copilot: Sign In`

**Soluciones:**
```bash
# Reiniciar Copilot
Ctrl+Shift+P > "GitHub Copilot: Restart Language Server"

# Re-autenticar
Ctrl+Shift+P > "GitHub Copilot: Sign Out" 
Ctrl+Shift+P > "GitHub Copilot: Sign In"

# Verificar configuración
Archivo > Preferencias > Configuración > buscar "copilot"
```

### ⚠️ **"Sugerencias muy lentas"**

**Optimizaciones:**
```json
{
    "github.copilot.advanced": {
        "length": 500,           // Límite de caracteres por sugerencia
        "temperature": 0.1,      // Menos aleatorio = más rápido
        "top_p": 0.1            // Menos opciones = más rápido
    }
}
```

### 🔒 **"Problemas de autenticación corporativa"**

**Para ambientes empresariales:**
```json
{
    "github.copilot.proxy": "http://proxy.empresa.com:8080",
    "http.proxy": "http://proxy.empresa.com:8080",
    "http.proxyStrictSSL": false
}
```

---

## 🎪 **Ejercicio Práctico: Setup Challenge**

### ⏱️ **Tiempo: 10 minutos**

**Objetivo:** Cada participante configure su entorno óptimo

#### Checklist:
- [ ] ✅ Copilot activo y autenticado
- [ ] ⚙️ Settings.json actualizado con configuración recomendada
- [ ] ⌨️ Probar todos los atajos de teclado
- [ ] 🔧 Al menos 2 extensiones complementarias instaladas
- [ ] 🧪 Crear archivo de prueba y verificar sugerencias

#### 🧪 **Archivo de prueba:**
```python
# test_setup.py
# Escribe solo esto y deja que Copilot complete:

# Función para calcular factorial


# Clase para gestionar usuarios


# API REST con FastAPI

```

#### ✅ **Verificación exitosa:**
1. Copilot sugiere código inmediatamente
2. Los atajos funcionan correctamente  
3. El chat de Copilot responde
4. Las sugerencias son relevantes y útiles

---

## 📊 **Métricas de Productividad**

### 🎯 **Indicadores de configuración exitosa:**

- **Velocidad de sugerencias:** < 2 segundos
- **Relevancia:** > 80% de sugerencias útiles
- **Aceptación:** Usas `Tab` más que `Esc`
- **Fluidez:** Escribes comentarios y obtienes código

### 📈 **Tracking del progreso:**

**Antes del workshop:**
- Líneas de código por hora: ___
- Tiempo en documentación: ___
- Errores de sintaxis: ___

**Meta post-workshop:**
- Líneas de código por hora: +50%
- Tiempo en documentación: -30%
- Errores de sintaxis: -70%

---

## 🎮 **Mini-juegos de Setup**

### 🏃‍♂️ **Speed Setup Race:**
1. Equipos de 2-3 personas
2. ¿Quién configura Copilot más rápido?
3. Incluye: instalación, configuración, primer código generado

### 🎯 **Shortcut Master:**
1. Lista de 10 atajos en pantalla
2. Cada participante debe usarlos todos
3. Primer en completar la lista gana

### 🔧 **Troubleshooting Hero:**
1. Simular problemas comunes
2. ¿Quién los resuelve más rápido?
3. Problemas: Copilot desconectado, configuración incorrecta, etc.

---

## 📚 **Recursos Adicionales**

### 🌐 **Links útiles:**
- [VS Code Copilot Docs](https://code.visualstudio.com/docs/copilot/overview)
- [GitHub Copilot Shortcuts Reference](https://docs.github.com/copilot/using-github-copilot/keyboard-shortcuts-for-github-copilot)
- [Copilot Best Practices](https://docs.github.com/copilot/using-github-copilot/best-practices-for-using-github-copilot)

### 🛠️ **Comandos útiles:**
```bash
# Ver todos los comandos de Copilot
Ctrl+Shift+P > "GitHub Copilot"

# Debug de problemas
Ctrl+Shift+P > "Developer: Reload Window"
Ctrl+Shift+P > "Developer: Toggle Developer Tools"
```

---

> 🎯 **Objetivo:** Al final de esta sección, todos deben tener un setup optimizado y conocer las herramientas esenciales para maximizar la productividad con Copilot.