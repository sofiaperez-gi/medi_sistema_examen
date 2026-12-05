-- 1. Número de pacientes atendidos por cada médico
SELECT 
    m.id_medico,
    m.nombre_completo AS medico,
    COUNT(a.id_atencion) AS total_atenciones
FROM medicos m
LEFT JOIN atencion_pacientes a ON m.id_medico = a.id_medico
GROUP BY m.id_medico, m.nombre_completo
ORDER BY total_atenciones DESC;

-- 2. Total de días de vacaciones planificadas y disfrutadas por cada empleado
SELECT 
    e.id_empleado,
    e.nombre_completo AS empleado,
    e.tipo_empleo,
    COALESCE(SUM(ve.dias_planificados), 0) AS total_dias_planificados,
    COALESCE(SUM(ve.dias_disfrutados), 0) AS total_dias_disfrutados
FROM empleados e
LEFT JOIN vacaciones_empleados ve ON e.id_empleado = ve.id_empleado
GROUP BY e.id_empleado, e.nombre_completo, e.tipo_empleo
ORDER BY e.nombre_completo;

-- 3. Médicos con mayor cantidad de horas de consulta en la semana
SELECT 
    m.id_medico,
    m.nombre_completo AS medico,
    COALESCE(SUM(h.horas_consulta), 0) AS total_horas_semana
FROM medicos m
LEFT JOIN horario_consulta h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre_completo
ORDER BY total_horas_semana DESC;

-- 4. Número de sustituciones realizadas por cada médico sustituto
SELECT 
    m.id_medico,
    m.nombre_completo AS medico_sustituto,
    COUNT(s.id_sustitucion) AS total_sustituciones_realizadas
FROM medicos m
LEFT JOIN sustituciones s ON m.id_medico = s.id_medico_sustituto
GROUP BY m.id_medico, m.nombre_completo
ORDER BY total_sustituciones_realizadas DESC;

-- 5. Número de médicos que están actualmente en sustitución
SELECT 
    COUNT(DISTINCT s.id_medico_sustituido) AS medicos_actualmente_en_sustitucion
FROM sustituciones s
WHERE s.activa = TRUE
  AND CURDATE() BETWEEN s.fecha_inicio AND s.fecha_fin;

-- 6. Horas totales de consulta por médico por día de la semana
SELECT 
    m.id_medico,
    m.nombre_completo AS medico,
    h.dia_semana,
    SUM(h.horas_consulta) AS total_horas_dia
FROM horario_consulta h
INNER JOIN medicos m ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre_completo, h.dia_semana
ORDER BY m.nombre_completo, FIELD(h.dia_semana, 'Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo');

-- 7. Médico con mayor cantidad de pacientes asignados
SELECT 
    m.id_medico,
    m.nombre_completo AS medico,
    COUNT(p.id_paciente) AS pacientes_asignados
FROM medicos m
LEFT JOIN pacientes p ON m.id_medico = p.id_medico_asignado
GROUP BY m.id_medico, m.nombre_completo
ORDER BY pacientes_asignados DESC
LIMIT 1;

-- 8. Empleados con más de 10 días de vacaciones disfrutadas
SELECT 
    e.id_empleado,
    e.nombre_completo AS empleado,
    e.tipo_empleo,
    COALESCE(SUM(ve.dias_disfrutados), 0) AS total_dias_disfrutados
FROM empleados e
INNER JOIN vacaciones_empleados ve ON e.id_empleado = ve.id_empleado
GROUP BY e.id_empleado, e.nombre_completo, e.tipo_empleo
HAVING total_dias_disfrutados > 10
ORDER BY total_dias_disfrutados DESC;

-- 9. Médicos que actualmente están realizando una sustitución
SELECT DISTINCT
    m.id_medico,
    m.nombre_completo AS medico_sustituto,
    s.id_medico_sustituido,
    s.fecha_inicio,
    s.fecha_fin
FROM sustituciones s
INNER JOIN medicos m ON s.id_medico_sustituto = m.id_medico
WHERE s.activa = TRUE
  AND CURDATE() BETWEEN s.fecha_inicio AND s.fecha_fin
ORDER BY m.nombre_completo;

-- 10. Promedio de horas de consulta por médico por día de la semana
SELECT 
    m.id_medico,
    m.nombre_completo AS medico,
    h.dia_semana,
    AVG(h.horas_consulta) AS promedio_horas_dia
FROM horario_consulta h
INNER JOIN medicos m ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre_completo, h.dia_semana
ORDER BY m.nombre_completo, FIELD(h.dia_semana, 'Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo');

-- 11. Empleados con mayor número de pacientes atendidos por los médicos bajo su supervisión
SELECT 
    e.id_empleado,
    e.nombre_completo AS empleado,
    e.tipo_empleo,
    COUNT(a.id_atencion) AS pacientes_atendidos_supervisados
FROM empleados e
LEFT JOIN supervision_medicos sup ON e.id_empleado = sup.id_empleado
LEFT JOIN atencion_pacientes a ON sup.id_medico = a.id_medico
GROUP BY e.id_empleado, e.nombre_completo, e.tipo_empleo
ORDER BY pacientes_atendidos_supervisados DESC;

-- 12. Médicos con más de 5 pacientes y total de horas de consulta en la semana
SELECT 
    m.id_medico,
    m.nombre_completo AS medico,
    COALESCE(pac.total_pacientes, 0) AS total_pacientes_asignados,
    COALESCE(hor.total_horas_semana, 0) AS total_horas_semana
FROM medicos m
LEFT JOIN (
    SELECT id_medico_asignado, COUNT(*) AS total_pacientes
    FROM pacientes
    GROUP BY id_medico_asignado
) pac ON m.id_medico = pac.id_medico_asignado
LEFT JOIN (
    SELECT id_medico, SUM(horas_consulta) AS total_horas_semana
    FROM horario_consulta
    GROUP BY id_medico
) hor ON m.id_medico = hor.id_medico
WHERE COALESCE(pac.total_pacientes, 0) > 5
ORDER BY total_pacientes_asignados DESC, total_horas_semana DESC;

-- 13. Total de días de vacaciones planificadas y disfrutadas por cada tipo de empleado
SELECT 
    e.tipo_empleo,
    COALESCE(SUM(ve.dias_planificados), 0) AS total_dias_planificados,
    COALESCE(SUM(ve.dias_disfrutados), 0) AS total_dias_disfrutados
FROM empleados e
LEFT JOIN vacaciones_empleados ve ON e.id_empleado = ve.id_empleado
GROUP BY e.tipo_empleo
ORDER BY e.tipo_empleo;

-- 14. Total de pacientes por cada tipo de médico
SELECT 
    m.tipo_medico,
    COUNT(p.id_paciente) AS total_pacientes
FROM medicos m
LEFT JOIN pacientes p ON m.id_medico = p.id_medico_asignado
GROUP BY m.tipo_medico
ORDER BY total_pacientes DESC;

-- 15. Total de horas de consulta por médico y día de la semana
SELECT 
    m.id_medico,
    m.nombre_completo AS medico,
    h.dia_semana,
    SUM(h.horas_consulta) AS total_horas_consulta
FROM horario_consulta h
INNER JOIN medicos m ON h.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombre_completo, h.dia_semana
ORDER BY m.nombre_completo, FIELD(h.dia_semana, 'Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo');

-- 16. Número de sustituciones por tipo de médico
SELECT 
    m.tipo_medico,
    COUNT(s.id_sustitucion) AS numero_sustituciones
FROM sustituciones s
INNER JOIN medicos m ON s.id_medico_sustituido = m.id_medico
GROUP BY m.tipo_medico
ORDER BY numero_sustituciones DESC;

-- 17. Total de pacientes por médico y por especialidad
SELECT 
    m.id_medico,
    m.nombre_completo AS medico,
    e.nombre AS especialidad,
    COUNT(p.id_paciente) AS total_pacientes
FROM medicos m
INNER JOIN especialidades e ON m.id_especialidad = e.id_especialidad
LEFT JOIN pacientes p ON m.id_medico = p.id_medico_asignado
GROUP BY m.id_medico, m.nombre_completo, e.nombre
ORDER BY e.nombre, total_pacientes DESC;

-- 18. Empleados y médicos con más de 20 días de vacaciones planificadas
SELECT 
    'Empleado' AS rol,
    e.nombre_completo AS persona,
    SUM(ve.dias_planificados) AS total_dias_planificados
FROM empleados e
INNER JOIN vacaciones_empleados ve ON e.id_empleado = ve.id_empleado
GROUP BY e.id_empleado, e.nombre_completo
HAVING total_dias_planificados > 20

UNION ALL

SELECT 
    'Médico' AS rol,
    m.nombre_completo AS persona,
    SUM(vm.dias_planificados) AS total_dias_planificados
FROM medicos m
INNER JOIN vacaciones_medicos vm ON m.id_medico = vm.id_medico
GROUP BY m.id_medico, m.nombre_completo
HAVING total_dias_planificados > 20

ORDER BY total_dias_planificados DESC;

-- 19. Médicos con el mayor número de pacientes actualmente en sustitución
SELECT 
    m.id_medico,
    m.nombre_completo AS medico_titular_sustituido,
    COUNT(p.id_paciente) AS pacientes_en_sustitucion
FROM sustituciones s
INNER JOIN medicos m ON s.id_medico_sustituido = m.id_medico
INNER JOIN pacientes p ON p.id_medico_asignado = m.id_medico
WHERE s.activa = TRUE
  AND CURDATE() BETWEEN s.fecha_inicio AND s.fecha_fin
GROUP BY m.id_medico, m.nombre_completo
ORDER BY pacientes_en_sustitucion DESC;

-- 20. Total de horas de consulta por especialidad y día de la semana
SELECT 
    e.nombre AS especialidad,
    h.dia_semana,
    SUM(h.horas_consulta) AS total_horas_consulta
FROM horario_consulta h
INNER JOIN medicos m ON h.id_medico = m.id_medico
INNER JOIN especialidades e ON m.id_especialidad = e.id_especialidad
GROUP BY e.id_especialidad, e.nombre, h.dia_semana
ORDER BY e.nombre, FIELD(h.dia_semana, 'Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo');