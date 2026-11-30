CREATE DATABASE IF NOT EXISTS medi_sistema;
USE medi_sistema;

-- Epecialidades o tipos de medico 
CREATE TABLE especialidades(
id_especialidad INT auto_increment PRIMARY KEY,
nombre VARCHAR(100) NOT NULL UNIQUE 
);
-- Medicos: tutular , interior o sustituto 
CREATE TABLE medicos(
id_medicos INT auto_increment PRIMARY KEY,
nombre_completo VARCHAR(120) NOT NULL,
id_especialidad INT NOT NULL,
constraint fk_medico_especialidad
	foreign key (id_especialidad) REFERENCES especialidad(id_especialidad)
);

-- Horario de consulta por medico y dia de la semana
CREATE TABLE horario_consulta (
id_horario INT AUTO_INCREMENT PRIMARY KEY,
id_medico INT NOT NULL,
dia_semana ENUM ('Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo') NOT NULL,
horario_inicio TIME NOT NULL,
horario_fin TIME NOT NULL,
horario_consulta DECIMAL(5,2) NOT NULL,
constraint fk_horario_medico 
	FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);

-- Periodos de sustitucion (Medico sustituto suple a un medico Titular)
CREATE TABLE Sustituciones (
id_sustitucion INT auto_increment PRIMARY KEY,
id_medico_sustituto  INT NOT NULL,
id_medico_sustituido INT NOT NULL,
fecha_inicio DATE NOT NULL,
fecha_fin DATE NOT NULL,
activa boolean NOT NULL DEFAULT FALSE,
CONSTRAINT fk_sust_medico_sustituto 
	FOREIGN KEY (id_medico_sustituto) REFERENCES medicos(id_medico),
CONSTRAINT fk_sust_medico_sustituido
	FOREIGN KEY (id_medico_sustituido) REFERENCES medicos(id_medico)

);

-- Empleados no medicos (ATS, Axiliar de enfermeria, Celador, administrativo )
CREATE TABLE empleados (
id_empleado INT auto_increment PRIMARY KEY,
nombre_completo VARCHAR(120) NOT NULL,
tipo_empleo ENUM('ATS', 'Auxiliar de enfermeria', 'Celador', 'Administrativo') NOT NULL
);

-- Relacion de supervision entre empleados y medicos 
CREATE TABLE supervision_medicos (
id_supervison INT auto_increment PRIMARY KEY,
id_empleado INT NOT NULL,
id_medico INT NOT NULL,
constraint fk_sup_empleado 
	foreign key (id_empelado) REFERENCES empelados(id_empleado),
constraint fk_sup_medico
	foreign key (id_medico) references medicos(id_medico)
);

-- Pacientes 
CREATE TABLE pacientes (
id_paciente INT auto_increment primary key,
nombre_completo VARCHAR(120) NOT NULL,
id_medico_asignado INT NOT NULL, 
constraint fk_paciente_medico 
	foreign key (id_medico_asignado) references medicos(id_medico)
);

-- Registro de consulta 
CREATE TABLE atencion_pacientes(
id_atencion INT auto_increment primary key,
id_paciente INT NOT NULL,
id_medico INT NOT NULL,
id_sustitucion INT NOT NULL,
fecha_atencion DATE NOT NULL,
constraint fk_atencion_paciente 
	foreign key (id_paciente) references pacientes(id_paciente),
 constraint fk_atencion_medico
	foreign key (id_medico) references medicos(id_medico),
constraint fk_atencion_sustitucion 
	foreign key (id_sustitucion) references sustituciones(id_sustitucion)
);

-- Vacaciones planificadas y disfrutadas para empleados
CREATE TABLE vacaciones_empleados (
    id_vacacion_empleado INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    dias_planificados INT NOT NULL DEFAULT 0,
    dias_disfrutados INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_vac_emp_empleado
        FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado)
);

-- Vacaciones planificadas y disfrutadas para médicos
CREATE TABLE vacaciones_medicos (
    id_vacacion_medico INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    dias_planificados INT NOT NULL DEFAULT 0,
    dias_disfrutados INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_vac_med_medico
        FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);