-- Consulta optimizada que factoriza todos los bloques del reporte original mediante CTEs.
WITH cencos_base AS (
    SELECT
        'Datos Cencos'::text AS modulo,
        '1'::text AS orden,
        q.regid,
        o2.apertura,
        RIGHT(o4.id, 4) AS idsucursal,
        q.fecha,
        q1.fechaem,
        q.idpadre AS promoviid,
        q.arti AS codarti,
        q.detalle AS detallearti,
        o1.detalle AS distribucion,
        o2.porcentaje AS porc_sucursal,
        o4.sucursal AS sucursal,
        o1.id AS idplanilla,
        o3.porccencos,
        ce.nombre AS deta_cencos,
        q.dbschemaid,
        SUM(q.importereg * (o2.porcentaje / 100)) AS importe_sucursal,
        MAX(o3.bienestar) AS porc_bienestar,
        MAX(o3.medicamento) AS porc_medicamento
    FROM qobjetocomprasdet q
        LEFT JOIN qobjetocompras q1 ON q1.id = q.idpadre
        LEFT JOIN o_distribucion o1 ON q1.c_distribucion = o1.id
        LEFT JOIN O_DISUCURSAL o2 ON o1.id = o2.idpadre
        LEFT JOIN o_discencos o3 ON o2.id = o3.idpadre
        LEFT JOIN o_sucursales o4 ON o2.sucursal = o4.id
        LEFT JOIN cencos ce ON o3.cencos = ce.codigo
    WHERE
        o1.id <> ''
        AND q1.reversion = '0'
    GROUP BY
        q.regid,
        o2.apertura,
        RIGHT(o4.id, 4),
        q.fecha,
        q1.fechaem,
        q.idpadre,
        o1.id,
        q.arti,
        q.detalle,
        o1.detalle,
        o2.porcentaje,
        o4.sucursal,
        o3.porccencos,
        ce.nombre,
        q.dbschemaid
),

cencos_union AS (
    SELECT
        modulo,
        orden,
        CAST(regid AS varchar) AS id,
        idsucursal,
        fecha AS fechaapertura,
        fecha AS fechacierre,
        fechaem,
        (importe_sucursal * (porccencos / 100)) AS importe,
        promoviid,
        codarti,
        detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        'Porc. Cencos ' || porccencos AS porccencos,
        '' AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM cencos_base
    WHERE apertura = '0'

    UNION ALL

    SELECT
        modulo,
        orden,
        CAST(regid || '1' AS varchar) AS id,
        idsucursal,
        fecha AS fechaapertura,
        fecha AS fechacierre,
        fechaem,
        (importe_sucursal * (porccencos / 100) * (porc_bienestar / 100)) AS importe,
        promoviid,
        codarti,
        detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        'Porc. Cencos ' || porccencos AS porccencos,
        'Bienestar  Porc. ' || porc_bienestar AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM cencos_base
    WHERE apertura = '1'

    UNION ALL

    SELECT
        modulo,
        orden,
        CAST(regid || '2' AS varchar) AS id,
        idsucursal,
        fecha AS fechaapertura,
        fecha AS fechacierre,
        fechaem,
        (importe_sucursal * (porccencos / 100) * (porc_medicamento / 100)) AS importe,
        promoviid,
        codarti,
        detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        'Porc. Cencos ' || porccencos AS porccencos,
        'Medicamento  Porc.' || porc_medicamento AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM cencos_base
    WHERE apertura = '1'
),

rrhh_nov_base AS (
    SELECT
        'Datos RRHH - Novedades con Distribucion '::text AS modulo,
        '2'::text AS orden,
        sn.row_oid,
        o2.apertura,
        RIGHT(o4.id, 4) AS idsucursal,
        sli.apertura AS fechaapertura,
        sli.cierre AS fechacierre,
        sli.cierre AS fechaem,
        sl.nombre AS promoviid,
        sc1.id AS codarti,
        sc1.nombre AS detallearti,
        o1.detalle AS distribucion,
        o2.porcentaje AS porc_sucursal,
        o4.sucursal AS sucursal,
        o1.id AS idplanilla,
        ce.nombre AS deta_cencos,
        sn.dbschemaid,
        ROUND(SUM(CAST(((sn.cantidad * sl1.importe) * (o2.porcentaje / 100)) * (o3.porccencos / 100) AS numeric)), 2) AS importe_cantidad,
        ROUND(SUM(CAST(((sn.importe) * (o2.porcentaje / 100)) * (o3.porccencos / 100) AS numeric)), 2) AS importe_monto,
        MAX(o3.bienestar) AS porc_bienestar,
        MAX(o3.medicamento) AS porc_medicamento
    FROM s_novedcto sn
        LEFT JOIN s_liquidalegajos sl ON sn.empleadoid = sl.empleadoid AND sn.liquidacionid = sl.liquidacionid
        LEFT JOIN s_liquidaconceptos sl1 ON sl.id = sl1.liquidalegajoid AND sn.conceptoid = sl1.conceptoid
        LEFT JOIN s_liquidacion sli ON sl.liquidacionid = sli.id
        LEFT JOIN s_empleados se ON sn.empleadoid = se.id
        LEFT JOIN s_conceptos sc1 ON sn.conceptoid = sc1.id
        LEFT JOIN o_distribucion o1 ON sn.campoa1 = o1.id
        LEFT JOIN O_DISUCURSAL o2 ON o1.id = o2.idpadre
        LEFT JOIN o_sucursales o4 ON o2.sucursal = o4.id
        LEFT JOIN o_discencos o3 ON o2.id = o3.idpadre
        LEFT JOIN cencos ce ON o3.cencos = ce.codigo
    WHERE
        sc1.c_reporte = '1'
        AND sn.campoa1 <> ''
        AND sc1.diario = 1
        AND EXISTS (
            SELECT 1
            FROM s_liquidalegajos slx
            WHERE sn.liquidacionid = slx.liquidacionid
              AND sn.empleadoid = slx.empleadoid
        )
    GROUP BY
        sn.row_oid,
        o2.apertura,
        RIGHT(o4.id, 4),
        sli.apertura,
        sli.cierre,
        sl.nombre,
        sc1.id,
        sc1.nombre,
        o1.detalle,
        o2.porcentaje,
        o4.sucursal,
        o1.id,
        ce.nombre,
        sn.dbschemaid
),

rrhh_nov_union AS (
    SELECT
        modulo,
        orden,
        CAST(row_oid AS varchar) AS id,
        idsucursal,
        fechaapertura,
        fechacierre,
        fechaem,
        CASE
            WHEN COALESCE(importe_cantidad, 0) = 0 THEN COALESCE(importe_monto, 0)
            ELSE COALESCE(importe_cantidad, 0)
        END AS importe,
        promoviid,
        codarti,
        detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        '' AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM rrhh_nov_base
    WHERE apertura = '0'

    UNION ALL

    SELECT
        modulo,
        orden,
        CAST(row_oid || '1' AS varchar) AS id,
        idsucursal,
        fechaapertura,
        fechacierre,
        fechaem,
        CASE
            WHEN COALESCE(importe_cantidad, 0) = 0 THEN COALESCE(importe_monto, 0)
            ELSE COALESCE(importe_cantidad, 0)
        END * (COALESCE(porc_bienestar, 0) / 100) AS importe,
        promoviid,
        codarti,
        detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        'Bienestar  Porc. ' || porc_bienestar AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM rrhh_nov_base
    WHERE apertura = '1'

    UNION ALL

    SELECT
        modulo,
        orden,
        CAST(row_oid || '2' AS varchar) AS id,
        idsucursal,
        fechaapertura,
        fechacierre,
        fechaem,
        CASE
            WHEN COALESCE(importe_cantidad, 0) = 0 THEN COALESCE(importe_monto, 0)
            ELSE COALESCE(importe_cantidad, 0)
        END * (COALESCE(porc_medicamento, 0) / 100) AS importe,
        promoviid,
        codarti,
        detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        'Medicamento  Proc.' || porc_medicamento AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM rrhh_nov_base
    WHERE apertura = '1'
),

rrhh_emp_base AS (
    SELECT
        'Datos RRHH - Novedades con Distribucion de Empleado'::text AS modulo,
        '2'::text AS orden,
        sn.row_oid,
        o2.apertura,
        RIGHT(o4.id, 4) AS idsucursal,
        sli.apertura AS fechaapertura,
        sli.cierre AS fechacierre,
        sli.cierre AS fechaem,
        sl.nombre AS promoviid,
        sc1.id AS codarti,
        sc1.nombre AS detallearti,
        o1.detalle AS distribucion,
        o2.porcentaje AS porc_sucursal,
        o4.sucursal AS sucursal,
        o1.id AS idplanilla,
        ce.nombre AS deta_cencos,
        sn.dbschemaid,
        ROUND(SUM(CAST(((sn.cantidad * sl1.importe) * (o2.porcentaje / 100)) * (o3.porccencos / 100) AS numeric)), 2) AS importe_cantidad,
        ROUND(SUM(CAST(((sn.importe) * (o2.porcentaje / 100)) * (o3.porccencos / 100) AS numeric)), 2) AS importe_monto,
        MAX(o3.bienestar) AS porc_bienestar,
        MAX(o3.medicamento) AS porc_medicamento
    FROM s_novedcto sn
        LEFT JOIN s_liquidalegajos sl ON sn.empleadoid = sl.empleadoid AND sn.liquidacionid = sl.liquidacionid
        LEFT JOIN s_liquidaconceptos sl1 ON sl.id = sl1.liquidalegajoid AND sn.conceptoid = sl1.conceptoid
        LEFT JOIN s_liquidacion sli ON sl.liquidacionid = sli.id
        LEFT JOIN s_empleados se ON sn.empleadoid = se.id
        LEFT JOIN s_conceptos sc1 ON sn.conceptoid = sc1.id
        LEFT JOIN o_distribucion o1 ON se.c_areas = o1.id
        LEFT JOIN O_DISUCURSAL o2 ON o1.id = o2.idpadre
        LEFT JOIN o_sucursales o4 ON o2.sucursal = o4.id
        LEFT JOIN o_discencos o3 ON o2.id = o3.idpadre
        LEFT JOIN cencos ce ON o3.cencos = ce.codigo
    WHERE
        sc1.c_reporte = '1'
        AND sn.campoa1 = ''
        AND se.c_areas <> ''
        AND sc1.diario = 1
        AND EXISTS (
            SELECT 1
            FROM s_liquidalegajos slx
            WHERE sn.liquidacionid = slx.liquidacionid
              AND sn.empleadoid = slx.empleadoid
        )
    GROUP BY
        sn.row_oid,
        o2.apertura,
        RIGHT(o4.id, 4),
        sli.apertura,
        sli.cierre,
        sl.nombre,
        sc1.id,
        sc1.nombre,
        o1.detalle,
        o2.porcentaje,
        o4.sucursal,
        o1.id,
        ce.nombre,
        sn.dbschemaid
),

rrhh_emp_union AS (
    SELECT
        modulo,
        orden,
        CAST(row_oid || '3' AS varchar) AS id,
        idsucursal,
        fechaapertura,
        fechacierre,
        fechaem,
        CASE
            WHEN COALESCE(importe_cantidad, 0) = 0 THEN COALESCE(importe_monto, 0)
            ELSE COALESCE(importe_cantidad, 0)
        END AS importe,
        promoviid,
        codarti,
        detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        '' AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM rrhh_emp_base
    WHERE apertura = '0'

    UNION ALL

    SELECT
        modulo,
        orden,
        CAST(row_oid || '4' AS varchar) AS id,
        idsucursal,
        fechaapertura,
        fechacierre,
        fechaem,
        CASE
            WHEN COALESCE(importe_cantidad, 0) = 0 THEN COALESCE(importe_monto, 0)
            ELSE COALESCE(importe_cantidad, 0)
        END * (COALESCE(porc_bienestar, 0) / 100) AS importe,
        promoviid,
        codarti,
        detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        'Bienestar  Porc. ' || porc_bienestar AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM rrhh_emp_base
    WHERE apertura = '1'

    UNION ALL

    SELECT
        modulo,
        orden,
        CAST(row_oid || '5' AS varchar) AS id,
        idsucursal,
        fechaapertura,
        fechacierre,
        fechaem,
        CASE
            WHEN COALESCE(importe_cantidad, 0) = 0 THEN COALESCE(importe_monto, 0)
            ELSE COALESCE(importe_cantidad, 0)
        END * (COALESCE(porc_medicamento, 0) / 100) AS importe,
        promoviid,
        codarti,
        detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        'Medicamento  Porc.' || porc_medicamento AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM rrhh_emp_base
    WHERE apertura = '1'
),

rrhh_liq_base AS (
    SELECT
        'Datos RRHH - Liquidaciones por Concepto - sin Novedades'::text AS modulo,
        '2'::text AS orden,
        sl.row_oid,
        o2.apertura,
        RIGHT(o4.id, 4) AS idsucursal,
        sli.apertura AS fechaapertura,
        sli.cierre AS fechacierre,
        sli.cierre AS fechaem,
        sl.nombre AS promoviid,
        sc1.id AS codarti,
        sc1.nombre AS detallearti,
        o1.detalle AS distribucion,
        o2.porcentaje AS porc_sucursal,
        o4.sucursal AS sucursal,
        o1.id AS idplanilla,
        ce.nombre AS deta_cencos,
        sl.dbschemaid,
        ROUND(SUM(CAST(((sl1.cantidad * sl1.importe) * (o2.porcentaje / 100)) * (o3.porccencos / 100) AS numeric)), 2) AS importe_base,
        MAX(o3.bienestar) AS porc_bienestar,
        MAX(o3.medicamento) AS porc_medicamento
    FROM s_liquidalegajos sl
        LEFT JOIN s_liquidaconceptos sl1 ON sl.id = sl1.liquidalegajoid
        LEFT JOIN s_liquidacion sli ON sl.liquidacionid = sli.id
        LEFT JOIN s_empleados se ON sl.empleadoid = se.id
        LEFT JOIN s_conceptos sc1 ON sl1.conceptoid = sc1.id
        LEFT JOIN o_distribucion o1 ON se.c_areas = o1.id
        LEFT JOIN O_DISUCURSAL o2 ON o1.id = o2.idpadre
        LEFT JOIN o_sucursales o4 ON o2.sucursal = o4.id
        LEFT JOIN o_discencos o3 ON o2.id = o3.idpadre
        LEFT JOIN cencos ce ON o3.cencos = ce.codigo
    WHERE
        sc1.c_reporte = '1'
        AND sc1.diario = 0
    GROUP BY
        sl.row_oid,
        o2.apertura,
        RIGHT(o4.id, 4),
        sli.apertura,
        sli.cierre,
        sl.nombre,
        sc1.id,
        sc1.nombre,
        o1.detalle,
        o2.porcentaje,
        o4.sucursal,
        o1.id,
        ce.nombre,
        sl.dbschemaid
),

rrhh_liq_union AS (
    SELECT
        modulo,
        orden,
        CAST(row_oid || '6' AS varchar) AS id,
        idsucursal,
        fechaapertura,
        fechacierre,
        fechaem,
        importe_base AS importe,
        promoviid,
        codarti,
        detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        '' AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM rrhh_liq_base
    WHERE apertura = '0'

    UNION ALL

    SELECT
        modulo,
        orden,
        CAST(row_oid || '7' AS varchar) AS id,
        idsucursal,
        fechaapertura,
        fechacierre,
        fechaem,
        importe_base * (porc_bienestar / 100) AS importe,
        promoviid,
        codarti,
        detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        'Bienestar  Porc. ' || porc_bienestar AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM rrhh_liq_base
    WHERE apertura = '1'

    UNION ALL

    SELECT
        modulo,
        orden,
        CAST(row_oid || '8' AS varchar) AS id,
        idsucursal,
        fechaapertura,
        fechacierre,
        fechaem,
        importe_base * (porc_medicamento / 100) AS importe,
        promoviid,
        codarti,
        detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        'Medicamento  Porc.' || porc_medicamento AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM rrhh_liq_base
    WHERE apertura = '1'
),

cobranzas_base AS (
    SELECT
        'Datos Cobranzas'::text AS modulo,
        '3'::text AS orden,
        c.regid,
        o2.apertura,
        RIGHT(o4.id, 4) AS idsucursal,
        c.fecha,
        c.comp AS promoviid,
        o1.detalle AS distribucion,
        o2.porcentaje AS porc_sucursal,
        o4.sucursal AS sucursal,
        o1.id AS idplanilla,
        ce.nombre AS deta_cencos,
        c.dbschemaid,
        ROUND(SUM(CAST(c.impentra AS numeric)), 2) AS importe_base,
        MAX(o3.bienestar) AS porc_bienestar,
        MAX(o3.medicamento) AS porc_medicamento
    FROM cajamov c
        LEFT JOIN o_distribucion o1 ON c.c_distri = o1.id
        LEFT JOIN O_DISUCURSAL o2 ON o1.id = o2.idpadre
        LEFT JOIN o_sucursales o4 ON o2.sucursal = o4.id
        LEFT JOIN o_discencos o3 ON o2.id = o3.idpadre
        LEFT JOIN cencos ce ON o3.cencos = ce.codigo
    WHERE
        c.c_distri <> ''
        AND c.documento = 'R'
    GROUP BY
        c.regid,
        o2.apertura,
        RIGHT(o4.id, 4),
        c.fecha,
        c.comp,
        o1.detalle,
        o2.porcentaje,
        o4.sucursal,
        o1.id,
        ce.nombre,
        c.dbschemaid
),

cobranzas_union AS (
    SELECT
        modulo,
        orden,
        CAST(regid AS varchar) AS id,
        idsucursal,
        fecha AS fechaapertura,
        fecha AS fechacierre,
        fecha AS fechaem,
        importe_base AS importe,
        promoviid,
        '' AS codarti,
        '' AS detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        '' AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM cobranzas_base
    WHERE apertura = '0'

    UNION ALL

    SELECT
        modulo,
        orden,
        CAST(regid || '1' AS varchar) AS id,
        idsucursal,
        fecha AS fechaapertura,
        fecha AS fechacierre,
        fecha AS fechaem,
        importe_base * (porc_medicamento / 100) AS importe,
        promoviid,
        '' AS codarti,
        '' AS detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        'Medicamento  Proc.' || porc_medicamento AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM cobranzas_base
    WHERE apertura = '1'

    UNION ALL

    SELECT
        modulo,
        orden,
        CAST(regid || '2' AS varchar) AS id,
        idsucursal,
        fecha AS fechaapertura,
        fecha AS fechacierre,
        fecha AS fechaem,
        importe_base * (porc_bienestar / 100) AS importe,
        promoviid,
        '' AS codarti,
        '' AS detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        'Bienestar  Porc. ' || porc_bienestar AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        '' AS motivo,
        dbschemaid
    FROM cobranzas_base
    WHERE apertura = '1'
),

tesoreria_base AS (
    SELECT
        'Datos Tesoreria'::text AS modulo,
        '4'::text AS orden,
        c.regid,
        o2.apertura,
        RIGHT(o4.id, 4) AS idsucursal,
        c.fecha,
        c.comp AS promoviid,
        o1.detalle AS distribucion,
        o2.porcentaje AS porc_sucursal,
        o4.sucursal AS sucursal,
        o1.id AS idplanilla,
        ce.nombre AS deta_cencos,
        m.nombre AS motivo,
        c.dbschemaid,
        SUM(CAST((c.impentra) - (c.impsale) AS numeric)) AS importe_total,
        SUM(CAST((c.impentra) - (c.impsale) AS numeric) * (o2.porcentaje / 100)) AS importe_ponderado,
        MAX(o3.porccencos) AS porccencos,
        MAX(o3.bienestar) AS porc_bienestar,
        MAX(o3.medicamento) AS porc_medicamento
    FROM cajamov c
        LEFT JOIN o_distribucion o1 ON c.c_distri = o1.id
        LEFT JOIN O_DISUCURSAL o2 ON o1.id = o2.idpadre
        LEFT JOIN o_sucursales o4 ON o2.sucursal = o4.id
        LEFT JOIN o_discencos o3 ON o2.id = o3.idpadre
        LEFT JOIN cencos ce ON o3.cencos = ce.codigo
        LEFT JOIN motivos m ON c.codigo = m.codigo
    WHERE
        c.c_distri <> ''
        AND c.documento <> 'R'
        AND c.reversion <> 1
    GROUP BY
        c.regid,
        o2.apertura,
        RIGHT(o4.id, 4),
        c.fecha,
        c.comp,
        o1.detalle,
        o2.porcentaje,
        o4.sucursal,
        o1.id,
        ce.nombre,
        m.nombre,
        c.dbschemaid
),

tesoreria_union AS (
    SELECT
        modulo,
        orden,
        CAST(regid AS varchar) AS id,
        idsucursal,
        fecha AS fechaapertura,
        fecha AS fechacierre,
        fecha AS fechaem,
        ROUND(ABS(importe_total), 2) AS importe,
        promoviid,
        '' AS codarti,
        '' AS detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        '' AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        motivo,
        dbschemaid
    FROM tesoreria_base
    WHERE apertura = '0'

    UNION ALL

    SELECT
        modulo,
        orden,
        CAST(regid || '1' AS varchar) AS id,
        idsucursal,
        fecha AS fechaapertura,
        fecha AS fechacierre,
        fecha AS fechaem,
        ABS(importe_ponderado * (porccencos / 100) * (porc_bienestar / 100)) AS importe,
        promoviid,
        '' AS codarti,
        '' AS detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        'Bienestar  Porc. ' || porc_bienestar AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        motivo,
        dbschemaid
    FROM tesoreria_base
    WHERE apertura = '1'

    UNION ALL

    SELECT
        modulo,
        orden,
        CAST(regid || '2' AS varchar) AS id,
        idsucursal,
        fecha AS fechaapertura,
        fecha AS fechacierre,
        fecha AS fechaem,
        ABS(importe_ponderado * (porccencos / 100) * (porc_medicamento / 100)) AS importe,
        promoviid,
        '' AS codarti,
        '' AS detallearti,
        distribucion,
        porc_sucursal,
        sucursal,
        idplanilla,
        '' AS porccencos,
        'Medicamento  Porc.' || porc_medicamento AS apertura,
        'Centro de Costos: ' || ' ' || deta_cencos AS deta_cencos,
        motivo,
        dbschemaid
    FROM tesoreria_base
    WHERE apertura = '1'
)

SELECT * FROM cencos_union
UNION ALL
SELECT * FROM rrhh_nov_union
UNION ALL
SELECT * FROM rrhh_emp_union
UNION ALL
SELECT * FROM rrhh_liq_union
UNION ALL
SELECT * FROM cobranzas_union
UNION ALL
SELECT * FROM tesoreria_union;
