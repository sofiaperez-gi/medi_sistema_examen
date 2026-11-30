-- Consultas 

-- 1. Número de pacientes atendidos por cada médico
SELECT
    m.id_medico,
    m.nombre_completo,
    COUNT(ap.id_atencion) AS total_pacientes_atendidos
FROM medicos m
LEFT JOIN atenciones_pacientes ap ON m.id_medico = ap.id_medico
GROUP BY m.id_medico, m.nombre_completo;
 
-- 2. Total de días de vacaciones planificadas y disfrutadas por cada empleado
SELECT
    e.id_empleado,
    e.nombre_completo,
    COALESCE(SUM(ve.dias_planificados), 0) AS total_dias_planificados,
    COALESCE(SUM(ve.dias_disfrutados), 0) AS total_dias_disfrutados
FROM empleados e
LEFT JOIN vacaciones_empleados ve ON e.id_empleado = ve.id_empleado
GROUP BY e.id_empleado, e.nombre_completo;

-- 3.Medicos con mayor cantidad de consultas a la semana 
SELECT 
	m.id_medico,
    m.nombre_completo,
    COALESCE(SUM(hc.horas_consulta), 0) AS horas,semanales 
FROM medicos m
LEFT join horarion_consulta hc ON m.id_medico = hc.id_medico 
GROUP BY m.id_medico, m.nombre_completo 
ORDER BY horas_semanales DESC;

-- 4.Número de sustituciones realizadas por cada médico sustituto
SELECT 
	m.id_medico_sustituto,
    m.nombre completo,
    COUNT(s.id_sustitusion) AS numero_
    

-- 5. Número de médicos que están actualmente en sustitución
SELECT 
	COUNT(DISTINCT id_medico_sustituido) AS medicos_actualmente_en_sustitucion 
FROM sustituciones 
WHERE activa = TRUE 
	OR CURDATE() between fecha_inico AND fecha_fin;
    


