# 🔄 Checkpoints y Gestión de Estado

## 🎯 **¿Qué son los Checkpoints?**

Los checkpoints permiten **restaurar diferentes estados** de las conversaciones de chat, especialmente útil cuando realizas cambios en múltiples archivos.

### ✅ **Activar Checkpoints**
```json
// En VS Code Settings
{
  "github.copilot.chat.checkpoints.enabled": true
}
```

## 🛠️ **Ejercicio Práctico: Manejo de Checkpoints**

### **Paso 1: Crear Proyecto Base (5 min)**
```python
# Crear archivo: proyecto_checkpoint/main.py
def calcular_suma(a, b):
    return a + b

def calcular_producto(a, b):
    return a * b

if __name__ == "__main__":
    print("Calculadora básica")
```

### **Paso 2: Usar Agent Mode con Checkpoint (10 min)**

1. **Abrir Copilot Chat** (`Ctrl+I`)
2. **Cambiar a Agent Mode**
3. **Prompt inicial**:
   ```
   Refactoriza este proyecto para crear una calculadora completa con:
   - Clase Calculator
   - Métodos para operaciones básicas
   - Tests unitarios
   - Documentación
   
   Trabaja en múltiples archivos y crea checkpoints después de cada cambio mayor.
   ```

### **Paso 3: Crear Checkpoints Manuales (5 min)**

Después de cada cambio significativo:
- **Clic derecho** en el chat
- **"Create Checkpoint"**
- **Nombrar** el checkpoint descriptivamente:
  - `"Estructura inicial de clases"`
  - `"Tests unitarios agregados"`
  - `"Documentación completa"`

### **Paso 4: Restaurar Estados (5 min)**

1. **Hacer un cambio problemático** intencionalmente
2. **Ver lista de checkpoints** en el panel lateral
3. **Restaurar** a un estado anterior
4. **Comparar** los cambios revertidos

## 🎪 **Challenge Avanzado (Bonus)**

**Scenario**: Estás desarrollando una API y algo sale mal...

1. Usar Agent Mode para crear una API FastAPI completa
2. Crear checkpoints en cada milestone
3. Introducir un "bug" intencionalmente
4. Usar checkpoints para volver al estado funcional
5. Aplicar solo los cambios buenos del checkpoint problemático

## 💡 **Mejores Prácticas**

### ✅ **DO**
- Crear checkpoints **antes de cambios experimentales**
- **Nombrar descriptivamente** cada checkpoint
- Usar con **Agent Mode** para proyectos complejos
- **Revisar diferencias** antes de restaurar

### ❌ **DON'T**
- No crear demasiados checkpoints (saturar la lista)
- No depender únicamente de checkpoints (usar Git también)
- No restaurar sin revisar qué se va a perder

## 🔗 **Integración con Git**

```bash
# Checkpoint workflow recomendado
git add .
git commit -m "Before Copilot refactoring"

# Usar checkpoints para iteraciones
# Si todo sale bien:
git add .
git commit -m "Successful Copilot refactoring"

# Si algo sale mal:
# Restaurar checkpoint + Git reset si es necesario
```

## 📊 **Métricas de Éxito**

- [ ] Activaste checkpoints correctamente
- [ ] Creaste al menos 3 checkpoints con nombres descriptivos  
- [ ] Restauraste exitosamente a un estado anterior
- [ ] Combinaste checkpoints con Git workflow
- [ ] Usaste checkpoints durante Agent Mode