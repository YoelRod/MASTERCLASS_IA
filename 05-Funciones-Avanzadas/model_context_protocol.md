# 🌐 Model Context Protocol (MCP) - Setup Completo

## 🎯 **¿Qué es MCP?**

**Model Context Protocol** es una forma estandarizada para que los LLMs se conecten con **herramientas externas**, bases de datos, APIs y recursos.

### 🧩 **Conceptos Clave**
- **Resources**: Exponen datos (como GET requests)
- **Tools**: Proveen funcionalidades (como POST/PUT requests)  
- **Servers**: Ejecutan localmente o remotamente

## ⚙️ **Configuración Inicial**

### **Paso 1: Habilitar MCP en VS Code**
```json
// Settings JSON
{
  "github.copilot.chat.mcp.enabled": true
}
```

### **Paso 2: Configurar Archivo MCP**
```json
// .vscode/mcp.json
{
  "servers": {
    "weather-server": {
      "type": "stdio",
      "command": "/opt/homebrew/bin/uv",
      "args": [
        "--directory", "/path/to/weather_mcp",
        "run", "weather.py"
      ]
    }
  }
}
```

## 🛠️ **Ejercicio: Weather MCP Server**

### **Paso 1: Clonar Repositorio de Ejemplo (5 min)**
```bash
git clone https://github.com/Visma-Tech-Cloud-and-VCDM/example-mcp-servers
cd example-mcp-servers/weather_mcp
```

### **Paso 2: Instalar Dependencias (5 min)**
```bash
# Instalar uv (si no lo tienes)
pip install uv

# Instalar dependencias del proyecto
uv sync
```

### **Paso 3: Configurar MCP.json (2 min)**
```json
{
  "servers": {
    "my-weather-server": {
      "type": "stdio",
      "command": "/opt/homebrew/bin/uv",
      "args": [
        "--directory", "/Users/[TU-USUARIO]/repos/example-mcp-servers/weather_mcp",
        "run", "weather.py"
      ]
    }
  }
}
```

### **Paso 4: Probar Conexión (3 min)**

1. **Reiniciar VS Code**
2. **Abrir Agent Mode** en Copilot Chat
3. **Probar consulta**:
   ```
   ¿Cuál es el clima actual en Nueva York?
   ```

**Resultado esperado**: Copilot debe usar el servidor MCP para obtener datos reales del clima.

## 🚀 **Servidores MCP Útiles para Desarrollo**

### **1. GitHub Integration**
```json
{
  "github-server": {
    "type": "stdio", 
    "command": "npx",
    "args": ["@modelcontextprotocol/server-github"]
  }
}
```

**Casos de uso**:
- Consultar issues y PRs
- Análisis de repositorios
- Estadísticas de contribuciones

### **2. Browser Control**
```json
{
  "browser-server": {
    "type": "stdio",
    "command": "npx", 
    "args": ["@modelcontextprotocol/server-browser"]
  }
}
```

**Casos de uso**:
- Testing automatizado con Playwright
- Web scraping guiado
- Verificación de deployments

### **3. AWS Integration**
```json
{
  "aws-server": {
    "type": "stdio",
    "command": "npx",
    "args": ["@modelcontextprotocol/server-aws"]
  }
}
```

**Casos de uso**:
- Gestión de recursos AWS
- Deployment automatizado
- Monitoring y logs

## 🎪 **Challenge: Automatización de Testing**

**Objetivo**: Crear un flujo automatizado que use MCP para testing.

### **Setup (10 min)**:
1. Instalar Playwright MCP server
2. Configurar conexión con tu aplicación web
3. Configurar Jira MCP (opcional)

### **Challenge (15 min)**:
```
Usa Agent Mode con MCP para:

1. Leer un ticket de Jira con caso de prueba manual
2. Crear un test automatizado en Playwright 
3. Ejecutar el test paso a paso
4. Reportar resultados en formato estructurado
5. Sugerir mejoras al caso de prueba

Si no tienes Jira, crea un caso de prueba manual ficticio.
```

## ⚠️ **Consideraciones de Seguridad**

### **🔒 Riesgos Importantes**
- **Servidores no verificados**: Pueden ejecutar código malicioso
- **Exposición de datos**: APIs pueden filtrar información sensible  
- **Autorización débil**: Aún se está estandarizando

### **✅ Mejores Prácticas**
```json
// Usar servidores locales cuando sea posible
{
  "local-only-server": {
    "type": "stdio",
    "command": "./local-server.py"
  }
}
```

- **Revisar código** de servidores MCP antes de usar
- **Limitar permisos** de red y filesystem
- **Usar en entornos de desarrollo** únicamente
- **No exponer puertos** innecesariamente

## 📊 **Casos de Uso Empresariales**

### **1. Obtener desde Jira → Implementar**
```
Agent Mode + Jira MCP:
1. Lee ticket de Jira automáticamente
2. Analiza requerimientos 
3. Genera implementación completa
4. Crea tests
5. Actualiza estado del ticket
```

### **2. Monitoring Automatizado**
```
Agent Mode + AWS MCP:
1. Monitorea logs de producción
2. Detecta patrones de error
3. Propone fixes automáticos
4. Crea PRs con soluciones
```

### **3. Documentation Pipeline**
```
Agent Mode + GitHub MCP:
1. Analiza cambios en PR
2. Genera documentación actualizada
3. Actualiza README y wikis
4. Notifica a stakeholders
```

## 🎯 **Métricas de Éxito**

- [ ] Configuraste MCP correctamente en VS Code
- [ ] Conectaste al menos un servidor MCP funcional
- [ ] Realizaste consultas exitosas a través de MCP
- [ ] Entiendes los riesgos de seguridad
- [ ] Identificaste casos de uso para tu workflow
- [ ] Completaste el challenge de testing (bonus)

## 📚 **Recursos Adicionales**

- [Lista oficial de servidores MCP](https://github.com/modelcontextprotocol/servers)
- [Documentación MCP](https://modelcontextprotocol.io/)
- [Crear tu propio servidor MCP](https://modelcontextprotocol.io/quickstart)