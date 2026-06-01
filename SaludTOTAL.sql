CREATE DATABASE SaludTotal;
USE SaludTotal;

-- TABLA PACIENTE
CREATE TABLE Paciente (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    documento VARCHAR(20) NOT NULL UNIQUE,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    direccion VARCHAR(150),
    telefono VARCHAR(20)
);

-- TABLA ESPECIALIDAD
CREATE TABLE Especialidad (
    id_especialidad INT AUTO_INCREMENT PRIMARY KEY,
    nombre_especialidad VARCHAR(100) NOT NULL
);

-- TABLA MEDICO
CREATE TABLE Medico (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    licencia_profesional VARCHAR(50) NOT NULL UNIQUE,
    id_especialidad INT NOT NULL,
    
    FOREIGN KEY (id_especialidad)
    REFERENCES Especialidad(id_especialidad)
);

-- TABLA CITA
CREATE TABLE Cita (
    id_cita INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    consultorio VARCHAR(50),
    estado VARCHAR(30),
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,

    FOREIGN KEY (id_paciente)
    REFERENCES Paciente(id_paciente),

    FOREIGN KEY (id_medico)
    REFERENCES Medico(id_medico)
);

-- TABLA DIAGNOSTICO
CREATE TABLE Diagnostico (
    id_diagnostico INT AUTO_INCREMENT PRIMARY KEY,
    descripcion TEXT NOT NULL,
    tratamiento TEXT NOT NULL,
    id_cita INT NOT NULL,

    FOREIGN KEY (id_cita)
    REFERENCES Cita(id_cita)
);

-- INSERTAR PACIENTE
DELIMITER //

CREATE PROCEDURE InsertarPaciente(
    IN p_documento VARCHAR(20),
    IN p_nombres VARCHAR(100),
    IN p_apellidos VARCHAR(100),
    IN p_fecha DATE,
    IN p_direccion VARCHAR(150),
    IN p_telefono VARCHAR(20)
)
BEGIN
    INSERT INTO Paciente(
        documento,
        nombres,
        apellidos,
        fecha_nacimiento,
        direccion,
        telefono
    )
    VALUES(
        p_documento,
        p_nombres,
        p_apellidos,
        p_fecha,
        p_direccion,
        p_telefono
    );
END //

DELIMITER ;

-- CONSULTAR PACIENTES
CREATE VIEW VistaPacientes AS
SELECT * FROM Paciente;

-- ACTUALIZAR PACIENTE
DELIMITER //

CREATE PROCEDURE ActualizarPaciente(
    IN p_id INT,
    IN p_direccion VARCHAR(150),
    IN p_telefono VARCHAR(20)
)
BEGIN
    UPDATE Paciente
    SET direccion = p_direccion,
        telefono = p_telefono
    WHERE id_paciente = p_id;
END //

DELIMITER ;

-- ELIMINAR PACIENTE
DELIMITER //

CREATE PROCEDURE EliminarPaciente(
    IN p_id INT
)
BEGIN
    DELETE FROM Paciente
    WHERE id_paciente = p_id;
END //

DELIMITER ;

SELECT 
    c.id_cita,
    c.fecha,
    c.hora,
    c.consultorio,
    c.estado,

    p.nombres AS nombre_paciente,
    p.apellidos AS apellido_paciente,

    m.nombres AS nombre_medico,
    m.apellidos AS apellido_medico,

    e.nombre_especialidad

FROM Cita c

INNER JOIN Paciente p
ON c.id_paciente = p.id_paciente

INNER JOIN Medico m
ON c.id_medico = m.id_medico

INNER JOIN Especialidad e
ON m.id_especialidad = e.id_especialidad;