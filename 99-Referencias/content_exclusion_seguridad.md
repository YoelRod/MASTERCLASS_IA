# 🛡️ Content Exclusion y Seguridad

## 🎯 **¿Por qué Content Exclusion?**

Prevenir que GitHub Copilot acceda a archivos sensibles que contienen:
- **🔑 API Keys y credenciales**
- **🔐 Passwords y secrets**  
- **📊 Datos de producción/clientes**
- **💼 Información propietaria**

## ⚙️ **Configuración a Nivel de Repositorio**

### **Paso 1: Ir a GitHub Repository Settings**
1. Navegar a tu repositorio en GitHub
2. **Settings** → **Copilot** 
3. **Content exclusion** section

### **Paso 2: Configurar Patrones de Exclusión**
```bash
# Ejemplos de patrones útiles
**/*.env
**/*.env.*
**/secrets/
**/config/production.*
**/*.pem
**/*.key
**/node_modules/
**/build/
**/dist/
**/.vscode/settings.json
**/logs/
**/*.log
**/tmp/
**/temp/
**/*.backup
**/*.sql
**/migrations/
**/seed/
```

## 🏢 **Configuración Organizacional**

### **Para Administradores de GitHub**
1. **GitHub Organization** → **Settings**
2. **Copilot** → **Content exclusion**
3. **Configurar políticas globales** para todos los repos

### **Ejemplo de Política Organizacional**
```bash
# Exclusiones automáticas para toda la org
**/*.env*
**/.env*
**/secrets/**
**/private/**
**/*.pem
**/*.p12
**/*.jks
**/keystore.*
**/.aws/
**/.ssh/
**/config/production.*
**/config/staging.*
**/*.backup
**/*.dump
**/*.sql
**/logs/**
**/node_modules/**
**/vendor/**
```

## 🛠️ **Ejercicio Práctico: Configurar Exclusiones (10 min)**

### **Paso 1: Crear Estructura de Prueba (3 min)**
```bash
mkdir security-test-project
cd security-test-project

# Crear archivos sensibles de ejemplo
echo "API_KEY=sk-1234567890abcdef" > .env
echo "DATABASE_PASSWORD=super_secret" > config/production.env
echo "-----BEGIN PRIVATE KEY-----" > certs/private.key
mkdir logs && echo "ERROR: Database connection failed" > logs/app.log
```

### **Paso 2: Configurar Exclusiones (4 min)**
En GitHub repository settings, agregar:
```
**/.env
**/.env.*
**/config/production.*
**/certs/*.key
**/logs/**
```

### **Paso 3: Verificar Exclusión (3 min)**
1. **Abrir VS Code** en el proyecto
2. **Intentar usar Copilot** en archivos excluidos
3. **Verificar** que no hay code completion
4. **Probar** que Copilot Chat no conoce el contenido

## 🔍 **Efectos de Content Exclusion**

### **❌ Lo que NO funcionará en archivos excluidos:**
- Code completion/IntelliSense
- Copilot Chat context sobre el contenido
- Code review automático
- Sugerencias basadas en el archivo

### **✅ Lo que SÍ seguirá funcionando:**
- Chat general (no relacionado con archivos excluidos)
- Sugerencias en otros archivos no excluidos
- Funcionalidades generales de VS Code

## 🚨 **Otros Riesgos de Seguridad**

### **1. Tech Debt y Vulnerabilidades**
```python
# ❌ Copilot podría sugerir código vulnerable
import pickle
def load_data(file_path):
    with open(file_path, 'rb') as f:
        return pickle.load(f)  # Vulnerable a code injection

# ✅ Mejor alternativa
import json
def load_data(file_path):
    with open(file_path, 'r') as f:
        return json.load(f)  # Más seguro
```

### **2. Información Desactualizada**
LLMs tienen **knowledge cutoff dates** y pueden sugerir:
- Versiones obsoletas de librerías
- Prácticas de seguridad desactualizadas
- APIs deprecadas

### **3. Overconfidence en Código Generado**
```python
# Código que "parece" correcto pero tiene problemas sutiles
def authenticate_user(username, password):
    # ⚠️ Vulnerable a timing attacks
    stored_hash = get_password_hash(username)
    return hashlib.sha256(password.encode()).hexdigest() == stored_hash
```

## 🛡️ **Mejores Prácticas de Seguridad**

### **✅ DO - Implementa Salvaguardas**
```json
// Pre-commit hooks
{
  "husky": {
    "hooks": {
      "pre-commit": "lint-staged && secret-scan"
    }
  }
}
```

```yaml
# GitHub Actions para security scanning  
name: Security Scan
on: [push, pull_request]
jobs:
  security:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Run Trivy vulnerability scanner
        uses: aquasecurity/trivy-action@master
      - name: Run semgrep
        uses: returntocorp/semgrep-action@v1
```

### **✅ DO - Code Review Crítico**
```python
# Siempre revisar código generado por IA
def process_payment(amount, card_number):
    # ⚠️ Revisar: ¿Está validando correctamente?
    # ⚠️ Revisar: ¿Hay logging de datos sensibles?
    # ⚠️ Revisar: ¿Maneja errores apropiadamente?
    pass
```

### **❌ DON'T - Confianza Ciega**
```python
# ❌ No aceptar sin revisión
def sql_query(user_input):
    query = f"SELECT * FROM users WHERE name = '{user_input}'"
    return execute_query(query)  # SQL Injection vulnerability!
```

## 🔧 **Herramientas Complementarias**

### **1. Dependency Scanning**
```yaml
# Dependabot configuration
version: 2
updates:
  - package-ecosystem: "pip"
    directory: "/"
    schedule:
      interval: "weekly"
    alerts: true
```

### **2. Secret Scanning**
```bash
# Git hooks para detectar secrets
#!/bin/sh
# .git/hooks/pre-commit
git diff --cached --name-only | xargs grep -l "api_key\|password\|secret" && echo "⚠️  Potential secret detected!" && exit 1
```

### **3. Static Analysis**
```python
# Configurar linters estrictos
# pylint, bandit, safety, etc.
bandit -r . -f json -o bandit-report.json
```

## 🎪 **Challenge: Security Audit (15 min)**

### **Scenario**
Tu equipo ha estado usando Copilot intensivamente. Necesitas hacer un security audit.

### **Tasks**
1. **Identificar archivos sensibles** en un proyecto existente
2. **Configurar content exclusion** apropiado  
3. **Encontrar 3 vulnerabilidades** potenciales en código generado
4. **Proponer mitigaciones** para cada vulnerabilidad
5. **Configurar** al menos 2 herramientas de security scanning

### **Bonus Points**
- Automatizar security checks en CI/CD
- Crear checklist de code review para IA-generated code
- Proponer políticas organizacionales

## 📊 **Métricas de Éxito**

- [ ] Configuraste content exclusion correctamente
- [ ] Identificaste al menos 5 tipos de archivos sensibles
- [ ] Entiendes los riesgos específicos de código generado por IA
- [ ] Implementaste herramientas de security scanning
- [ ] Desarrollaste criterio crítico para code review
- [ ] Creaste políticas de seguridad para tu equipo

## 📚 **Recursos Adicionales**

- [GitHub Content Exclusion Docs](https://docs.github.com/en/copilot/managing-github-copilot-in-your-organization/setting-policies-for-github-copilot-in-your-organization)
- [OWASP AI Security Guidelines](https://owasp.org/www-project-ai-security-and-privacy-guide/)
- [Dependabot Security Updates](https://docs.github.com/en/code-security/dependabot)