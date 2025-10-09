# Consulta optimizada del reporte de costos

La consulta completa ahora está factoriza en una serie de *Common Table Expressions* (CTEs) que calculan una sola vez las
combinaciones de *joins*, agrupaciones y porcentajes para cada bloque funcional del reporte. A partir de esas CTEs “base” se
generan las variantes finales (normal, Bienestar, Medicamento, etc.) con `UNION ALL` pequeños y baratos.

## Organización general

```sql
WITH cencos_base AS (...),
     cencos_union AS (...),
     rrhh_nov_base AS (...),
     rrhh_nov_union AS (...),
     rrhh_emp_base AS (...),
     rrhh_emp_union AS (...),
     rrhh_liq_base AS (...),
     rrhh_liq_union AS (...),
     cobranzas_base AS (...),
     cobranzas_union AS (...),
     tesoreria_base AS (...),
     tesoreria_union AS (...)
SELECT * FROM cencos_union
UNION ALL SELECT * FROM rrhh_nov_union
UNION ALL SELECT * FROM rrhh_emp_union
UNION ALL SELECT * FROM rrhh_liq_union
UNION ALL SELECT * FROM cobranzas_union
UNION ALL SELECT * FROM tesoreria_union;
```

Cada bloque `*_base` concentra todo el trabajo pesado del módulo correspondiente:

- **Datos Cencos**: suma los importes por distribución de compras y expone los porcentajes de Bienestar/Medicamento una sola vez.
- **RRHH - Novedades**: maneja tanto las novedades con distribución asignada en la novedad como las heredadas del empleado, con la
  lógica de fallback entre `cantidad * importe` y `importe` directo consolidada en la CTE.
- **RRHH - Liquidaciones sin novedades**: agrupa por planilla y concepto y reutiliza el mismo importe para las variantes de
  Bienestar y Medicamento.
- **Datos Cobranzas**: calcula el importe bruto de recaudación por distribución y reutiliza el resultado para aplicar los
  porcentajes adicionales cuando la apertura es `1`.
- **Datos Tesorería**: separa la suma total (para apertura `0`) del monto ponderado por distribución (para las variantes con
  porcentajes), evitando repetir las mismas sumas y `JOIN` contra motivos y distribución.

Las CTEs `*_union` convierten esas métricas base en las filas finales del reporte, aplicando únicamente los sufijos de `id`, los
textos de `apertura` y las ponderaciones necesarias. De esta manera se evita recalcular *joins* y agregaciones idénticas para cada
variante.

## Recomendaciones complementarias

- Asegúrate de contar con índices sobre las claves de relación principales (`q.idpadre`, `o1.id`, `o2.idpadre`, `sn.empleadoid`,
  `sn.liquidacionid`, `c.c_distri`, etc.) para que el motor pueda explotar al máximo la reducción de trabajo lograda por las CTEs.
- Si necesitas depurar o extender alguno de los bloques, trabaja directamente sobre la CTE base correspondiente: es el único lugar
  donde se definen los *joins* y las reglas de agregación para ese módulo.
