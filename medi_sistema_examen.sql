DROP DATABASE IF EXISTS medi_sistema;
CREATE DATABASE medi_sistema;
USE medi_sistema;

-- Especialidades o tipos de médico 
CREATE TABLE especialidades (
    id_especialidad INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE 
);

-- Médicos: titular, interino o sustituto 
CREATE TABLE medicos (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(120) NOT NULL,
    tipo_medico ENUM('Titular', 'Interino', 'Sustituto') NOT NULL,
    id_especialidad INT NOT NULL,
    CONSTRAINT fk_medico_especialidad
        FOREIGN KEY (id_especialidad) REFERENCES especialidades(id_especialidad)
);

-- Horario de consulta por médico y día de la semana
CREATE TABLE horario_consulta (
    id_horario INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    dia_semana ENUM('Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo') NOT NULL,
    horario_inicio TIME NOT NULL,
    horario_fin TIME NOT NULL,
    horas_consulta DECIMAL(5,2) NOT NULL,
    CONSTRAINT chk_horario_valido CHECK (horario_fin > horario_inicio),
    CONSTRAINT fk_horario_medico 
        FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);

-- Periodos de sustitución (Médico sustituto suple a un médico titular)
CREATE TABLE sustituciones (
    id_sustitucion INT AUTO_INCREMENT PRIMARY KEY,
    id_medico_sustituto INT NOT NULL,
    id_medico_sustituido INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    activa BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT chk_fechas_sustitucion CHECK (fecha_fin >= fecha_inicio),
    CONSTRAINT chk_medicos_distintos CHECK (id_medico_sustituto <> id_medico_sustituido),
    CONSTRAINT fk_sust_medico_sustituto 
        FOREIGN KEY (id_medico_sustituto) REFERENCES medicos(id_medico),
    CONSTRAINT fk_sust_medico_sustituido
        FOREIGN KEY (id_medico_sustituido) REFERENCES medicos(id_medico)
);

-- Empleados no médicos (ATS, Auxiliar de enfermería, Celador, Administrativo)
CREATE TABLE empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(120) NOT NULL,
    tipo_empleo ENUM('ATS', 'Auxiliar de enfermeria', 'Celador', 'Administrativo') NOT NULL
);

-- Relación de supervisión entre empleados y médicos 
CREATE TABLE supervision_medicos (
    id_supervision INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    id_medico INT NOT NULL,
    CONSTRAINT uq_supervision UNIQUE (id_empleado, id_medico),
    CONSTRAINT fk_sup_empleado 
        FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado),
    CONSTRAINT fk_sup_medico
        FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);

-- Pacientes 
CREATE TABLE pacientes (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(120) NOT NULL,
    id_medico_asignado INT NOT NULL, 
    CONSTRAINT fk_paciente_medico 
        FOREIGN KEY (id_medico_asignado) REFERENCES medicos(id_medico)
);

-- Registro de consulta (id_sustitucion permite NULL si atiende el titular)
CREATE TABLE atencion_pacientes (
    id_atencion INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,
    id_sustitucion INT NULL,
    fecha_atencion DATE NOT NULL,
    CONSTRAINT fk_atencion_paciente 
        FOREIGN KEY (id_paciente) REFERENCES pacientes(id_paciente),
    CONSTRAINT fk_atencion_medico
        FOREIGN KEY (id_medico) REFERENCES medicos(id_medico),
    CONSTRAINT fk_atencion_sustitucion 
        FOREIGN KEY (id_sustitucion) REFERENCES sustituciones(id_sustitucion)
);

-- Vacaciones planificadas y disfrutadas para empleados
CREATE TABLE vacaciones_empleados (
    id_vacacion_empleado INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    dias_planificados INT NOT NULL DEFAULT 0,
    dias_disfrutados INT NOT NULL DEFAULT 0,
    CONSTRAINT chk_vac_emp_dias CHECK (dias_planificados >= 0 AND dias_disfrutados >= 0),
    CONSTRAINT fk_vac_emp_empleado
        FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado)
);

-- Vacaciones planificadas y disfrutadas para médicos
CREATE TABLE vacaciones_medicos (
    id_vacacion_medico INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    dias_planificados INT NOT NULL DEFAULT 0,
    dias_disfrutados INT NOT NULL DEFAULT 0,
    CONSTRAINT chk_vac_med_dias CHECK (dias_planificados >= 0 AND dias_disfrutados >= 0),
    CONSTRAINT fk_vac_med_medico
        FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);