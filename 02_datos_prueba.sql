USE medi_sistema;

-- 1. Especialidades
INSERT INTO especialidades (nombre) VALUES
('Medicina General'),
('Pediatria'),
('Cardiologia'),
('Dermatologia');

-- 2. Médicos (Titular, Interino, Sustituto)
INSERT INTO medicos (nombre_completo, tipo_medico, id_especialidad) VALUES
('Dra. Laura Gomez', 'Titular', 1),
('Dr. Carlos Mendez', 'Titular', 2),
('Dra. Sofia Herrera', 'Interino', 3),
('Dr. Andres Rojas', 'Sustituto', 1),
('Dra. Valentina Castro', 'Sustituto', 2);

-- 3. Horarios de consulta
INSERT INTO horario_consulta (id_medico, dia_semana, horario_inicio, horario_fin, horas_consulta) VALUES
(1, 'Lunes', '08:00:00', '12:00:00', 4.00),
(1, 'Miercoles', '08:00:00', '12:00:00', 4.00),
(1, 'Viernes', '08:00:00', '11:00:00', 3.00),
(2, 'Martes', '07:00:00', '13:00:00', 6.00),
(2, 'Jueves', '07:00:00', '13:00:00', 6.00),
(3, 'Lunes', '13:00:00', '17:00:00', 4.00),
(3, 'Jueves', '13:00:00', '17:00:00', 4.00),
(4, 'Lunes', '08:00:00', '12:00:00', 4.00),
(5, 'Martes', '07:00:00', '13:00:00', 6.00);

-- 4. Sustituciones (incluye una activa en 2026-12-05 y otra histórica)
INSERT INTO sustituciones (id_medico_sustituto, id_medico_sustituido, fecha_inicio, fecha_fin, activa) VALUES
(4, 1, '2026-12-01', '2026-12-15', TRUE),
(5, 2, '2026-10-10', '2026-10-20', FALSE);

-- 5. Empleados no médicos
INSERT INTO empleados (nombre_completo, tipo_empleo) VALUES
('Maria Fernanda Diaz', 'ATS'),
('Jorge Luis Navarro', 'Auxiliar de enfermeria'),
('Pedro Antonio Silva', 'Celador'),
('Camila Andrea Ortiz', 'Administrativo');

-- 6. Supervisión entre empleados y médicos
INSERT INTO supervision_medicos (id_empleado, id_medico) VALUES
(1, 1),
(1, 4),
(2, 2),
(3, 3),
(4, 1),
(4, 2);

-- 7. Pacientes (Dra. Laura Gomez tiene 6 pacientes asignados para probar consultas con > 5 pacientes)
INSERT INTO pacientes (nombre_completo, id_medico_asignado) VALUES
('Ana Maria Ruiz', 1),
('Luis Miguel Torres', 1),
('Elena Patricia Vega', 1),
('Diego Alejandro Cruz', 1),
('Sara Sofia Mendoza', 1),
('Mateo Felipe Gil', 1),
('Valeria Nicole Pardo', 2),
('Sebastian David Mora', 2),
('Isabella Lucia Rey', 3),
('Samuel Esteban Niño', 3);

-- 8. Registro de atenciones a pacientes (con y sin sustitución)
INSERT INTO atencion_pacientes (id_paciente, id_medico, id_sustitucion, fecha_atencion) VALUES
(1, 4, 1, '2026-12-02'),
(2, 4, 1, '2026-12-03'),
(3, 1, NULL, '2026-11-20'),
(4, 1, NULL, '2026-11-22'),
(7, 5, 2, '2026-10-12'),
(8, 2, NULL, '2026-11-15'),
(9, 3, NULL, '2026-11-18'),
(10, 3, NULL, '2026-11-19');

-- 9. Vacaciones de empleados (incluye > 10 disfrutados y > 20 planificados)
INSERT INTO vacaciones_empleados (id_empleado, dias_planificados, dias_disfrutados) VALUES
(1, 25, 15),
(2, 18, 12),
(3, 15, 5),
(4, 22, 8);

-- 10. Vacaciones de médicos (incluye > 20 planificados)
INSERT INTO vacaciones_medicos (id_medico, dias_planificados, dias_disfrutados) VALUES
(1, 24, 10),
(2, 15, 7),
(3, 12, 4),
(4, 10, 2),
(5, 10, 0);