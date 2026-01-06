-- VISTA 1: REPORTE MAESTRO DE PROYECTOS (CONSOLIDADO)
-- Ahora incluye el conteo TOTAL de estudiantes y docentes en el proyecto.
CREATE OR REPLACE VIEW vw_reporte_maestro_proyectos AS
SELECT 
    pl.nombre AS plan_estrategico,
    pg.nombre AS programa,
    p.nombre AS proyecto,
    p.estado AS estado_proyecto,
    
    -- Fechas
    p.fecha_inicio AS inicio_proyecto,
    p.fecha_fin AS fin_proyecto,
    
    -- MÉTRICAS DE IMPACTO Y RECURSOS
    (SELECT COALESCE(SUM(f.cantidad_beneficiados), 0) 
     FROM fases f 
     WHERE f.id_proyecto = p.id_proyecto) AS total_beneficiados,
     
    -- Cuenta estudiantes únicos (DISTINCT) participando en el proyecto
    (SELECT COUNT(DISTINCT pe.id_estudiante) 
     FROM participaciones_estudiantes pe
     JOIN fases f2 ON pe.id_fase = f2.id_fase
     WHERE f2.id_proyecto = p.id_proyecto) AS total_estudiantes_proyecto,

    -- Cuenta docentes únicos (DISTINCT) participando en el proyecto
    (SELECT COUNT(DISTINCT df.id_docente) 
     FROM docentes_fases df
     JOIN fases f3 ON df.id_fase = f3.id_fase
     WHERE f3.id_proyecto = p.id_proyecto) AS total_docentes_proyecto,
    
    -- Ubicación
    er.nombre AS entidad_aliada,
    er.canton,
    er.provincia
FROM proyectos p
LEFT JOIN programas pg ON p.id_programa = pg.id_programa
LEFT JOIN planes pl ON pg.id_plan = pl.id_plan
LEFT JOIN entidades_receptoras er ON p.id_entidad = er.id_entidad;

-- VISTA 2: CUMPLIMIENTO ESTUDIANTIL
CREATE OR REPLACE VIEW vw_reporte_cumplimiento_estudiantes AS
SELECT 
    e.cedula,
    CONCAT(e.apellidos, ' ', e.nombres) AS estudiante,
    c.nombre AS carrera,
    p.nombre AS proyecto,
    f.nombre AS fase,
    pe.horas_asignadas,
    pe.horas_cumplidas,
    (pe.horas_asignadas - pe.horas_cumplidas) AS horas_restantes,
    pe.estado AS estado_participacion
FROM participaciones_estudiantes pe
LEFT JOIN estudiantes e ON pe.id_estudiante = e.id_estudiante
LEFT JOIN carreras c ON e.id_carrera = c.id_carrera
LEFT JOIN fases f ON pe.id_fase = f.id_fase
LEFT JOIN proyectos p ON f.id_proyecto = p.id_proyecto;

-- VISTA 3: CARGA DOCENTE
CREATE OR REPLACE VIEW vw_reporte_carga_docente AS
SELECT 
    CONCAT(d.apellidos, ' ', d.nombres) AS docente,
    d.dependencia,
    df.rol AS rol_proyecto,
    p.nombre AS proyecto,
    f.nombre AS fase_asignada,
    pa.nombre AS periodo_academico
FROM docentes_fases df
LEFT JOIN docentes d ON df.id_docente = d.id_docente
LEFT JOIN fases f ON df.id_fase = f.id_fase
LEFT JOIN proyectos p ON f.id_proyecto = p.id_proyecto
LEFT JOIN periodos_academicos pa ON f.id_periodo = pa.id_periodo;

-- VISTA 4: SEMÁFORO DE FASES (OPERATIVO)
-- Ahora incluye num_estudiantes y num_docentes por fase específica.
CREATE OR REPLACE VIEW vw_seguimiento_operativo_fases AS
SELECT 
    p.nombre AS proyecto,
    f.nombre AS fase,
    f.fecha_fin,
    f.cantidad_beneficiados,
    CASE 
        WHEN f.estado = 'Finalizada' THEN 'Completado'
        WHEN f.fecha_fin < CURDATE() THEN 'ATRASADO'
        WHEN f.fecha_fin BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY) THEN 'Por Vencer'
        ELSE 'A tiempo'
    END AS semaforo_tiempo,
    
    -- Conteo específico por fase
    (SELECT COUNT(*) FROM participaciones_estudiantes pe WHERE pe.id_fase = f.id_fase) AS num_estudiantes,
    (SELECT COUNT(*) FROM docentes_fases df WHERE df.id_fase = f.id_fase) AS num_docentes
    
FROM fases f
JOIN proyectos p ON f.id_proyecto = p.id_proyecto;

-- VISTA 5: AUDITORÍA DE USUARIOS
CREATE OR REPLACE VIEW vw_auditoria_usuarios_sistema AS
SELECT 
    u.id_usuario,
    CONCAT(u.apellido, ' ', u.nombre) AS usuario,
    u.rol,
    CASE WHEN u.estado = 1 THEN 'Activo' ELSE 'Inactivo' END AS estado_cuenta,
    u.ultimo_acceso
FROM usuarios u;