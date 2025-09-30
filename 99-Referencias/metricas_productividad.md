# 📊 Métricas de Productividad y Evaluación

## 🎯 **¿Por qué Medir el Impacto de GitHub Copilot?**

### **Objetivos de Medición:**
- **💡 ROI** (Return on Investment) de la implementación
- **📈 Mejoras** en velocidad y calidad de desarrollo
- **🎓 Curvas de aprendizaje** del equipo
- **🔍 Identificar** áreas de mejora y optimización
- **📊 Justificar** inversión y expansión

## 📈 **Métricas Clave de GitHub Copilot**

### **1. Acceptance Rate (Tasa de Aceptación)**
```bash
# Fórmula básica
Acceptance Rate = (Suggestions Accepted / Total Suggestions) × 100%

# Benchmarks típicos:
# 🟢 Excelente: >35%
# 🟡 Bueno: 25-35%  
# 🔴 Necesita mejora: <25%
```

**¿Qué indica?**
- Alta tasa = Sugerencias relevantes y útiles
- Baja tasa = Configuración o contexto inadecuado

### **2. Lines of Code (LoC) Generated**
```bash
# Métricas típicas
LoC Generated/Day = Total lines from Copilot / Working days
LoC Percentage = (Copilot LoC / Total LoC) × 100%

# Benchmarks de la industria:
# 🎯 Target: 30-50% del código desde Copilot
# 🚀 High performers: 50-70%
```

### **3. Time to First Suggestion**
```bash
# Latencia promedio
Avg Response Time = Σ(suggestion_time) / total_suggestions

# Objetivos:
# ⚡ Optimal: <100ms
# ✅ Good: 100-300ms
# ⚠️ Slow: >300ms
```

## 🔍 **Acceder a Métricas de GitHub Copilot**

### **Método 1: GitHub Dashboard (Organizacional)**
1. **GitHub.com** → **Organization Settings**
2. **Copilot** → **Usage & metrics**
3. **View detailed analytics**

### **Métricas Disponibles:**
- **Active users** por período
- **Acceptance rates** por equipo/usuario
- **Popular languages** y frameworks
- **Chat interactions** y patterns

### **Método 2: VS Code Telemetry**
```json
// settings.json para habilitar telemetría detallada
{
    "github.copilot.advanced": {
        "debug.overrideEngine": "copilot",
        "debug.testOverrideProxyUrl": "",
        "debug.showScores": true
    },
    "telemetry.telemetryLevel": "all"
}
```

### **Método 3: API de GitHub (Para Administradores)**
```python
import requests

def get_copilot_metrics(org_token, org_name):
    headers = {
        'Authorization': f'Bearer {org_token}',
        'Accept': 'application/vnd.github+json'
    }
    
    # Endpoint para métricas organizacionales
    url = f'https://api.github.com/orgs/{org_name}/copilot/usage'
    response = requests.get(url, headers=headers)
    
    return response.json()

# Ejemplo de uso
# metrics = get_copilot_metrics('your_token', 'your_org')
```

## 📊 **Ejercicio Práctico: Análisis de Métricas (15 min)**

### **Paso 1: Configurar Tracking Personal (5 min)**
```python
# create_productivity_tracker.py
import json
from datetime import datetime, timedelta
import os

class CopilotTracker:
    def __init__(self):
        self.data_file = 'copilot_metrics.json'
        self.load_data()
    
    def load_data(self):
        if os.path.exists(self.data_file):
            with open(self.data_file, 'r') as f:
                self.data = json.load(f)
        else:
            self.data = {
                'daily_metrics': {},
                'weekly_summaries': {},
                'project_metrics': {}
            }
    
    def log_session(self, suggestions_shown, suggestions_accepted, 
                   lines_generated, time_saved_minutes):
        today = datetime.now().strftime('%Y-%m-%d')
        
        if today not in self.data['daily_metrics']:
            self.data['daily_metrics'][today] = {
                'suggestions_shown': 0,
                'suggestions_accepted': 0,
                'lines_generated': 0,
                'time_saved_minutes': 0,
                'sessions': 0
            }
        
        day_data = self.data['daily_metrics'][today]
        day_data['suggestions_shown'] += suggestions_shown
        day_data['suggestions_accepted'] += suggestions_accepted
        day_data['lines_generated'] += lines_generated
        day_data['time_saved_minutes'] += time_saved_minutes
        day_data['sessions'] += 1
        
        self.save_data()
        return self.calculate_daily_stats(today)
    
    def calculate_daily_stats(self, date):
        day_data = self.data['daily_metrics'][date]
        acceptance_rate = (day_data['suggestions_accepted'] / 
                          max(day_data['suggestions_shown'], 1)) * 100
        
        return {
            'date': date,
            'acceptance_rate': round(acceptance_rate, 2),
            'lines_per_session': day_data['lines_generated'] // max(day_data['sessions'], 1),
            'time_saved': day_data['time_saved_minutes'],
            'productivity_boost': self.estimate_productivity_boost(day_data)
        }
    
    def estimate_productivity_boost(self, day_data):
        # Estimación: 1 línea generada = 30 segundos ahorrados en promedio
        estimated_savings = (day_data['lines_generated'] * 0.5) + day_data['time_saved_minutes']
        return round(estimated_savings, 1)
    
    def save_data(self):
        with open(self.data_file, 'w') as f:
            json.dump(self.data, f, indent=2)

# Uso del tracker
tracker = CopilotTracker()

# Ejemplo de logging de una sesión
stats = tracker.log_session(
    suggestions_shown=45,
    suggestions_accepted=18,
    lines_generated=150,
    time_saved_minutes=12
)

print("📊 Estadísticas del día:")
print(f"✅ Acceptance Rate: {stats['acceptance_rate']}%")
print(f"📝 Lines per session: {stats['lines_per_session']}")
print(f"⏰ Time saved: {stats['time_saved']} min")
print(f"🚀 Productivity boost: {stats['productivity_boost']} min")
```

### **Paso 2: Crear Dashboard de Métricas (5 min)**
```python
# metrics_dashboard.py
import matplotlib.pyplot as plt
import json
from datetime import datetime, timedelta

def create_productivity_dashboard(data_file='copilot_metrics.json'):
    with open(data_file, 'r') as f:
        data = json.load(f)
    
    daily_metrics = data['daily_metrics']
    
    # Preparar datos para gráficos
    dates = []
    acceptance_rates = []
    lines_generated = []
    time_saved = []
    
    for date_str, metrics in daily_metrics.items():
        dates.append(datetime.strptime(date_str, '%Y-%m-%d'))
        
        acceptance_rate = (metrics['suggestions_accepted'] / 
                          max(metrics['suggestions_shown'], 1)) * 100
        acceptance_rates.append(acceptance_rate)
        lines_generated.append(metrics['lines_generated'])
        time_saved.append(metrics['time_saved_minutes'])
    
    # Crear dashboard
    fig, ((ax1, ax2), (ax3, ax4)) = plt.subplots(2, 2, figsize=(15, 10))
    
    # Gráfico 1: Acceptance Rate
    ax1.plot(dates, acceptance_rates, marker='o', color='green')
    ax1.set_title('📈 Acceptance Rate Over Time')
    ax1.set_ylabel('Percentage (%)')
    ax1.grid(True, alpha=0.3)
    
    # Gráfico 2: Lines Generated
    ax2.bar([d.strftime('%m-%d') for d in dates], lines_generated, color='blue', alpha=0.7)
    ax2.set_title('📝 Lines Generated Daily')
    ax2.set_ylabel('Lines of Code')
    
    # Gráfico 3: Time Saved
    ax3.plot(dates, time_saved, marker='s', color='orange')
    ax3.set_title('⏰ Time Saved Daily')
    ax3.set_ylabel('Minutes')
    ax3.grid(True, alpha=0.3)
    
    # Gráfico 4: Productivity Trend
    productivity_scores = []
    for i, metrics in enumerate(daily_metrics.values()):
        # Score composite: acceptance_rate + lines/10 + time_saved/5
        score = acceptance_rates[i] + (lines_generated[i]/10) + (time_saved[i]/5)
        productivity_scores.append(score)
    
    ax4.fill_between(dates, productivity_scores, alpha=0.4, color='purple')
    ax4.plot(dates, productivity_scores, color='purple', linewidth=2)
    ax4.set_title('🚀 Overall Productivity Score')
    ax4.set_ylabel('Composite Score')
    
    plt.tight_layout()
    plt.savefig('copilot_productivity_dashboard.png', dpi=300, bbox_inches='tight')
    plt.show()
    
    return calculate_summary_stats(daily_metrics)

def calculate_summary_stats(daily_metrics):
    total_suggestions = sum(d['suggestions_shown'] for d in daily_metrics.values())
    total_accepted = sum(d['suggestions_accepted'] for d in daily_metrics.values())
    total_lines = sum(d['lines_generated'] for d in daily_metrics.values())
    total_time_saved = sum(d['time_saved_minutes'] for d in daily_metrics.values())
    
    avg_acceptance_rate = (total_accepted / max(total_suggestions, 1)) * 100
    
    return {
        'total_suggestions': total_suggestions,
        'total_accepted': total_accepted,
        'total_lines_generated': total_lines,
        'total_time_saved_hours': round(total_time_saved / 60, 2),
        'average_acceptance_rate': round(avg_acceptance_rate, 2),
        'estimated_productivity_gain': f"{round((total_time_saved + total_lines * 0.5) / 60, 1)}h"
    }

# Generar dashboard
# stats = create_productivity_dashboard()
```

### **Paso 3: Análisis de Resultados (5 min)**
```python
# analysis_reports.py
def generate_weekly_report(tracker):
    today = datetime.now()
    week_start = today - timedelta(days=7)
    
    weekly_data = []
    for date_str, metrics in tracker.data['daily_metrics'].items():
        date = datetime.strptime(date_str, '%Y-%m-%d')
        if date >= week_start:
            weekly_data.append((date, metrics))
    
    if not weekly_data:
        return "No hay datos de la semana pasada"
    
    # Calcular estadísticas semanales
    total_suggestions = sum(m['suggestions_shown'] for _, m in weekly_data)
    total_accepted = sum(m['suggestions_accepted'] for _, m in weekly_data)
    total_lines = sum(m['lines_generated'] for _, m in weekly_data)
    total_time_saved = sum(m['time_saved_minutes'] for _, m in weekly_data)
    
    avg_acceptance_rate = (total_accepted / max(total_suggestions, 1)) * 100
    
    report = f"""
📊 REPORTE SEMANAL DE COPILOT
================================

🎯 Métricas de Aceptación:
   • Total sugerencias: {total_suggestions}
   • Sugerencias aceptadas: {total_accepted}
   • Tasa de aceptación: {avg_acceptance_rate:.1f}%
   
📝 Productividad:
   • Líneas generadas: {total_lines}
   • Tiempo ahorrado: {total_time_saved} min ({total_time_saved/60:.1f}h)
   • Días activos: {len(weekly_data)}
   
🚀 Insights:
   • Promedio líneas/día: {total_lines // max(len(weekly_data), 1)}
   • Eficiencia: {'🟢 Excelente' if avg_acceptance_rate > 35 else '🟡 Buena' if avg_acceptance_rate > 25 else '🔴 Necesita mejora'}
   • Tendencia: {'📈 Creciendo' if len(weekly_data) > 3 else '📊 Estable'}

💡 Recomendaciones:
"""
    
    if avg_acceptance_rate < 25:
        report += "\n   • ⚠️ Mejorar contexto en archivos para mejores sugerencias"
    if total_lines < 100:
        report += "\n   • 🎯 Usar más Copilot para tareas repetitivas"
    if total_time_saved < 60:
        report += "\n   • ⏰ Aprovechar Copilot Chat para resolver problemas complejos"
    
    return report

# Generar reporte
# print(generate_weekly_report(tracker))
```

## 📊 **Benchmark de la Industria**

### **Métricas de Referencia (2024)**
```bash
# Según estudios de GitHub y desarrolladores
Average Acceptance Rate:
├── Python: 35-40%
├── JavaScript/TypeScript: 30-35%
├── Java: 25-30%
├── C#: 28-33%
└── Go: 32-37%

Productivity Gains:
├── Time to complete tasks: -25% to -55%
├── Code quality metrics: +15% to +25%
├── Developer satisfaction: +85% report positive impact
└── Learning curve: 2-4 weeks for full adoption
```

### **ROI Típico por Equipo**
```bash
# Cálculo de ROI mensual para equipo de 10 devs
Monthly Copilot Cost: $10/dev × 10 devs = $100
Time Saved: 2h/dev/week × 10 devs × 4 weeks = 80h/month  
Value of Time: 80h × $50/hour = $4,000
Net ROI: ($4,000 - $100) / $100 = 3,900% 💰
```

## 🎯 **Challenge: Crear Sistema de Métricas (20 min)**

### **Objetivo**
Implementar un sistema completo de tracking y análisis para tu uso de Copilot.

### **Tasks**
1. **Configurar** tracking automático en VS Code
2. **Implementar** el dashboard de métricas
3. **Analizar** tus patrones de uso actuales
4. **Identificar** 3 áreas de mejora específicas
5. **Crear plan** de optimización para próximas 2 semanas

### **Entregables**
- Dashboard funcional con gráficos
- Reporte semanal automatizado
- Benchmarking personal vs industria
- Plan de acción documentado

## 🏆 **Métricas de Éxito del Workshop**

- [ ] Implementaste sistema de tracking personalizado
- [ ] Generaste dashboard visual de métricas  
- [ ] Calculaste tu ROI personal/organizacional
- [ ] Identificaste patrones de uso y oportunidades
- [ ] Estableciste benchmarks y objetivos
- [ ] Creaste plan de mejora continua

## 📈 **KPIs a Monitorear Continuamente**

### **Técnicos:**
- **Acceptance rate** por lenguaje/proyecto
- **Lines generated** vs lines manually written
- **Time to suggestion** (performance)
- **Error rate** en código generado

### **Productividad:**
- **Tasks completed** per sprint/day
- **Bug density** en código con vs sin Copilot
- **Code review time** reduction
- **Learning velocity** para nuevas tecnologías

### **Satisfacción:**
- **Developer happiness** surveys
- **Adoption rate** dentro del equipo
- **Feature usage** (Chat vs IntelliSense vs etc.)

## 📚 **Recursos para Métricas Avanzadas**

- [GitHub Copilot Metrics API](https://docs.github.com/en/rest/copilot)
- [VS Code Extension Analytics](https://code.visualstudio.com/api/references/extension-analytics)
- [Developer Productivity Research](https://github.blog/2022-09-07-research-quantifying-github-copilots-impact-on-developer-productivity-and-happiness/)