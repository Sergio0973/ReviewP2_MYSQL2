DROP DATABASE IF EXISTS clinica_universitaria;
CREATE DATABASE clinica_universitaria;
USE clinica_universitaria;

/* PACIENTES */
CREATE TABLE pacientes (
    Paciente_ID VARCHAR(10) PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Telefono VARCHAR(20)
);

INSERT INTO pacientes (Paciente_ID, Nombre, Telefono) VALUES
('P-501', 'Juan Rivas', '600-111'),
('P-502', 'Ana Soto', '600-222'),
('P-503', 'Luis Paz', '600-333');

/* PROCEDIMIENTO ALMACENADO CRUD CON MANEJO DE ERRORES */

/* CREATE */
DROP PROCEDURE  sp_pacientes_create;
DELIMITER $$
CREATE PROCEDURE sp_pacientes_create(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_telefono VARCHAR(20)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('pacientes',1,'Error al insertar paciente');
        ROLLBACK;
    END;

    START TRANSACTION;
    INSERT INTO pacientes VALUES(p_id,p_nombre,p_telefono);
    COMMIT;
END$$
DELIMITER ;

/* READ */

DROP PROCEDURE sp_pacientes_read;
DELIMITER $$
CREATE PROCEDURE sp_pacientes_read(IN p_id VARCHAR(10))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('pacientes',2,'Error al consultar paciente');
    END;

    SELECT * FROM pacientes WHERE Paciente_ID=p_id;
END$$
DELIMITER ;

/* UPDATE */

DELIMITER $$
CREATE PROCEDURE sp_pacientes_update(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_telefono VARCHAR(20)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('pacientes',3,'Error al actualizar paciente');
        ROLLBACK;
    END;

    START TRANSACTION;
    UPDATE pacientes
       SET Nombre=p_nombre,
           Telefono=p_telefono
     WHERE Paciente_ID=p_id;
    COMMIT;
END$$
DELIMITER ;

/* DELETE */

DROP PROCEDURE sp_pacientes_delete;
DELIMITER $$
CREATE PROCEDURE sp_pacientes_delete(IN p_id VARCHAR(10))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('pacientes',4,'Error al eliminar paciente');
        ROLLBACK;
    END;

    START TRANSACTION;
    DELETE FROM pacientes WHERE Paciente_ID=p_id;
    COMMIT;
END$$
DELIMITER ;


/* FACULTADES */

CREATE TABLE facultades (
    Facultad_ID VARCHAR(10) PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Decano VARCHAR(50)
);

INSERT INTO facultades (Facultad_ID, Nombre, Decano) VALUES
('F01', 'Medicina', 'Dr. Wilson'),
('F02', 'Ciencias', 'Dr. Palmer');

/* PROCEDIMIENTO ALMACENADO CRUD CON MANEJO DE ERRORES */

/* CREATE */

DROP PROCEDURE  sp_facultades_create;
DELIMITER $$
CREATE PROCEDURE sp_facultades_create(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_decano VARCHAR(50)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('facultades',13,'Error al insertar facultad');
        ROLLBACK;
    END;

    START TRANSACTION;
    INSERT INTO facultades VALUES(p_id,p_nombre,p_decano);
    COMMIT;
END$$
DELIMITER ;

/* READ */

DROP PROCEDURE sp_facultades_read;
DELIMITER $$
CREATE PROCEDURE sp_facultades_read(IN p_id VARCHAR(10))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('facultades',14,'Error al consultar facultad');
    END;

    SELECT * FROM facultades WHERE Facultad_ID=p_id;
END$$
DELIMITER ;

/* UPDATE */

DROP PROCEDURE sp_facultades_update;
DELIMITER $$
CREATE PROCEDURE sp_facultades_update(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_decano VARCHAR(50)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('facultades',15,'Error al actualizar facultad');
        ROLLBACK;
    END;

    START TRANSACTION;
    UPDATE facultades
       SET Nombre=p_nombre,
           Decano=p_decano
     WHERE Facultad_ID=p_id;
    COMMIT;
END$$
DELIMITER ;


/* DELETE */

DROP PROCEDURE IF EXISTS sp_facultades_delete;
DELIMITER $$
CREATE PROCEDURE sp_facultades_delete(IN p_id VARCHAR(10))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('facultades',16,'Error al eliminar facultad');
        ROLLBACK;
    END;

    START TRANSACTION;
    DELETE FROM facultades WHERE Facultad_ID=p_id;
    COMMIT;
END$$
DELIMITER ;

/* MEDICOS */

CREATE TABLE medicos (
    Medico_ID VARCHAR(10) PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Especialidad VARCHAR(50)
);

INSERT INTO medicos (Medico_ID, Nombre, Especialidad) VALUES
('M-10', 'Dr. House', 'Infectología'),
('M-22', 'Dra. Grey', 'Cardiología'),
('M-30', 'Dr. Strange', 'Neurocirugía');

/* PROCEDIMIENTO ALMACENADO CRUD CON MANEJO DE ERRORES */

/* CREATE */

DROP PROCEDURE sp_medicos_create;
DELIMITER $$
CREATE PROCEDURE sp_medicos_create(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_especialidad VARCHAR(50)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('medicos',5,'Error al insertar medico');
        ROLLBACK;
    END;

    START TRANSACTION;
    INSERT INTO medicos VALUES(p_id,p_nombre,p_especialidad);
    COMMIT;
END$$
DELIMITER ;

/* READ */

DROP PROCEDURE  sp_medicos_read;
DELIMITER $$
CREATE PROCEDURE sp_medicos_read(IN p_id VARCHAR(10))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('medicos',6,'Error al consultar medico');
    END;

    SELECT * FROM medicos WHERE Medico_ID=p_id;
END$$
DELIMITER ;

/* UPDATE */

DROP PROCEDURE  sp_medicos_update;
DELIMITER $$
CREATE PROCEDURE sp_medicos_update(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_especialidad VARCHAR(50)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('medicos',7,'Error al actualizar medico');
        ROLLBACK;
    END;

    START TRANSACTION;
    UPDATE medicos
       SET Nombre=p_nombre,
           Especialidad=p_especialidad
     WHERE Medico_ID=p_id;
    COMMIT;
END$$
DELIMITER ;

/* DELETE */

DROP PROCEDURE  sp_medicos_delete;
DELIMITER $$
CREATE PROCEDURE sp_medicos_delete(IN p_id VARCHAR(10))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('medicos',8,'Error al eliminar medico');
        ROLLBACK;
    END;

    START TRANSACTION;
    DELETE FROM medicos WHERE Medico_ID=p_id;
    COMMIT;
END$$
DELIMITER ;


/* SEDES */

CREATE TABLE sedes (
    Sede_ID VARCHAR(10) PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Direccion VARCHAR(100)
);

INSERT INTO sedes (Sede_ID, Nombre, Direccion) VALUES
('S01', 'Centro Médico', 'Calle 5 #10'),
('S02', 'Clínica Norte', 'Av. Libertador');

/* PROCEDIMIENTO ALMACENADO CRUD CON MANEJO DE ERRORES */

/* CREATE */
DROP PROCEDURE sp_sedes_create;
DELIMITER $$
CREATE PROCEDURE sp_sedes_create(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_direccion VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('sedes',9,'Error al insertar sede');
        ROLLBACK;
    END;

    START TRANSACTION;
    INSERT INTO sedes VALUES(p_id,p_nombre,p_direccion);
    COMMIT;
END$$
DELIMITER ;

/* READ */

DROP PROCEDURE sp_sedes_read;
DELIMITER $$
CREATE PROCEDURE sp_sedes_read(IN p_id VARCHAR(10))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('sedes',10,'Error al consultar sede');
    END;

    SELECT * FROM sedes WHERE Sede_ID=p_id;
END$$
DELIMITER ;

/* UPDATE */

DROP PROCEDURE  sp_sedes_update;
DELIMITER $$
CREATE PROCEDURE sp_sedes_update(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_direccion VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('sedes',11,'Error al actualizar sede');
        ROLLBACK;
    END;

    START TRANSACTION;
    UPDATE sedes
       SET Nombre=p_nombre,
           Direccion=p_direccion
     WHERE Sede_ID=p_id;
    COMMIT;
END$$
DELIMITER ;

/* DELETE */

DROP PROCEDURE sp_sedes_delete;
DELIMITER $$
CREATE PROCEDURE sp_sedes_delete(IN p_id VARCHAR(10))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('sedes',12,'Error al eliminar sede');
        ROLLBACK;
    END;

    START TRANSACTION;
    DELETE FROM sedes WHERE Sede_ID=p_id;
    COMMIT;
END$$
DELIMITER ;

/* CITAS */

CREATE TABLE citas (
    Cod_Cita VARCHAR(10) PRIMARY KEY,
    Fecha DATE NOT NULL,
    Diagnostico VARCHAR(100),

    Paciente_ID VARCHAR(10),
    Medico_ID VARCHAR(10),
    Sede_ID VARCHAR(10),

    CONSTRAINT fk_cita_paciente
        FOREIGN KEY (Paciente_ID)
        REFERENCES pacientes(Paciente_ID),

    CONSTRAINT fk_cita_medico
        FOREIGN KEY (Medico_ID)
        REFERENCES medicos(Medico_ID),

    CONSTRAINT fk_cita_sede
        FOREIGN KEY (Sede_ID)
        REFERENCES sedes(Sede_ID)
);

INSERT INTO citas (Cod_Cita, Fecha, Diagnostico, Paciente_ID, Medico_ID, Sede_ID) VALUES
('C-001', '2024-05-10', 'Gripe Fuerte', 'P-501', 'M-10', 'S01'),
('C-002', '2024-05-11', 'Infección', 'P-502', 'M-10', 'S01'),
('C-003', '2024-05-12', 'Arritmia', 'P-501', 'M-22', 'S02'),
('C-004', '2024-05-15', 'Migraña', 'P-503', 'M-30', 'S02');

/* PROCEDIMIENTO ALMACENADO CRUD CON MANEJO DE ERRORES */

/* CREATE */

DROP PROCEDURE sp_citas_create;
DELIMITER $$
CREATE PROCEDURE sp_citas_create(
    IN p_cod VARCHAR(10),
    IN p_fecha DATE,
    IN p_diag VARCHAR(100),
    IN p_paciente VARCHAR(10),
    IN p_medico VARCHAR(10),
    IN p_sede VARCHAR(10)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('citas',17,'Error al insertar cita');
        ROLLBACK;
    END;

    START TRANSACTION;
    INSERT INTO citas VALUES(p_cod,p_fecha,p_diag,p_paciente,p_medico,p_sede);
    COMMIT;
END$$
DELIMITER ;

/* READ */

DROP PROCEDURE sp_citas_read;
DELIMITER $$
CREATE PROCEDURE sp_citas_read(IN p_cod VARCHAR(10))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('citas',18,'Error al consultar cita');
    END;

    SELECT * FROM citas WHERE Cod_Cita=p_cod;
END$$
DELIMITER ;

/* UPDATE */

DROP PROCEDURE sp_citas_update;
DELIMITER $$
CREATE PROCEDURE sp_citas_update(
    IN p_cod VARCHAR(10),
    IN p_fecha DATE,
    IN p_diag VARCHAR(100),
    IN p_paciente VARCHAR(10),
    IN p_medico VARCHAR(10),
    IN p_sede VARCHAR(10)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('citas',19,'Error al actualizar cita');
        ROLLBACK;
    END;

    START TRANSACTION;
    UPDATE citas
       SET Fecha=p_fecha,
           Diagnostico=p_diag,
           Paciente_ID=p_paciente,
           Medico_ID=p_medico,
           Sede_ID=p_sede
     WHERE Cod_Cita=p_cod;
    COMMIT;
END$$
DELIMITER ;

/* DELETE */

DROP PROCEDURE sp_citas_delete;
DELIMITER $$
CREATE PROCEDURE sp_citas_delete(IN p_cod VARCHAR(10))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('citas',20,'Error al eliminar cita');
        ROLLBACK;
    END;

    START TRANSACTION;
    DELETE FROM citas WHERE Cod_Cita=p_cod;
    COMMIT;
END$$
DELIMITER ;

/* MEDICAMENTOS */

CREATE TABLE medicamentos (
    Cod_Cita VARCHAR(10),
    Medicamento VARCHAR(50),
    Dosis VARCHAR(20),

    PRIMARY KEY (Cod_Cita, Medicamento),

    CONSTRAINT fk_medicamento_cita
        FOREIGN KEY (Cod_Cita)
        REFERENCES citas(Cod_Cita)
        ON DELETE CASCADE
);

INSERT INTO medicamentos (Cod_Cita, Medicamento, Dosis) VALUES
('C-001', 'Paracetamol', '500mg'),
('C-001', 'Ibuprofeno', '400mg'),
('C-002', 'Amoxicilina', '875mg'),
('C-003', 'Aspirina', '100mg'),
('C-004', 'Ergotamina', '1mg');

/* PROCEDIMIENTO ALMACENADO CRUD CON MANEJO DE ERRORES */

/* CREATE */

DROP PROCEDURE sp_medicamentos_create;
DELIMITER $$
CREATE PROCEDURE sp_medicamentos_create(
    IN p_cod VARCHAR(10),
    IN p_medicamento VARCHAR(50),
    IN p_dosis VARCHAR(20)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('medicamentos',21,'Error al insertar medicamento');
        ROLLBACK;
    END;

    START TRANSACTION;
    INSERT INTO medicamentos VALUES(p_cod,p_medicamento,p_dosis);
    COMMIT;
END$$
DELIMITER ;

/* READ */

DROP PROCEDURE sp_medicamentos_read;
DELIMITER $$
CREATE PROCEDURE sp_medicamentos_read(IN p_cod VARCHAR(10))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('medicamentos',22,'Error al consultar medicamento');
    END;

    SELECT * FROM medicamentos WHERE Cod_Cita=p_cod;
END$$
DELIMITER ;

/* UPDATE */
DROP PROCEDURE sp_medicamentos_update;
DELIMITER $$
CREATE PROCEDURE sp_medicamentos_update(
    IN p_cod VARCHAR(10),
    IN p_medicamento VARCHAR(50),
    IN p_dosis VARCHAR(20)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('medicamentos',23,'Error al actualizar medicamento');
        ROLLBACK;
    END;

    START TRANSACTION;
    UPDATE medicamentos
       SET Dosis=p_dosis
     WHERE Cod_Cita=p_cod
       AND Medicamento=p_medicamento;
    COMMIT;
END$$
DELIMITER ;

/* DELETE */

DROP PROCEDURE sp_medicamentos_delete;
DELIMITER $$
CREATE PROCEDURE sp_medicamentos_delete(
    IN p_cod VARCHAR(10),
    IN p_medicamento VARCHAR(50)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('medicamentos',24,'Error al eliminar medicamento');
        ROLLBACK;
    END;

    START TRANSACTION;
    DELETE FROM medicamentos
     WHERE Cod_Cita=p_cod
       AND Medicamento=p_medicamento;
    COMMIT;
END$$
DELIMITER ;

/* FACULTAD_MEDICOS */

CREATE TABLE facultad_medicos (
    Medico_ID VARCHAR(10),
    Facultad_ID VARCHAR(10),

    PRIMARY KEY (Medico_ID, Facultad_ID),

    CONSTRAINT fk_fm_medico
        FOREIGN KEY (Medico_ID)
        REFERENCES medicos(Medico_ID),

    CONSTRAINT fk_fm_facultad
        FOREIGN KEY (Facultad_ID)
        REFERENCES facultades(Facultad_ID)
);

INSERT INTO facultad_medicos (Medico_ID, Facultad_ID) VALUES
('M-10', 'F01'),
('M-22', 'F01'),
('M-30', 'F02');

/* PROCEDIMIENTO ALMACENADO CRUD CON MANEJO DE ERRORES */

/* CREATE */
DROP PROCEDURE sp_facultad_medicos_create;
DELIMITER $$
CREATE PROCEDURE sp_facultad_medicos_create(
    IN p_medico VARCHAR(10),
    IN p_facultad VARCHAR(10)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('facultad_medicos',25,'Error al insertar relacion');
        ROLLBACK;
    END;

    START TRANSACTION;
    INSERT INTO facultad_medicos VALUES(p_medico,p_facultad);
    COMMIT;
END$$
DELIMITER ;

/* READ */

DROP PROCEDURE IF EXISTS sp_facultad_medicos_read;
DELIMITER $$
CREATE PROCEDURE sp_facultad_medicos_read(IN p_medico VARCHAR(10))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('facultad_medicos',26,'Error al consultar relacion');
    END;

    SELECT * FROM facultad_medicos WHERE Medico_ID=p_medico;
END$$
DELIMITER ;

/* UPDATE */

DROP PROCEDURE sp_facultad_medicos_update;
DELIMITER $$
CREATE PROCEDURE sp_facultad_medicos_update(
    IN p_medico_old VARCHAR(10),
    IN p_facultad_old VARCHAR(10),
    IN p_medico_new VARCHAR(10),
    IN p_facultad_new VARCHAR(10)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('facultad_medicos',27,'Error al actualizar relacion');
        ROLLBACK;
    END;

    START TRANSACTION;
    UPDATE facultad_medicos
       SET Medico_ID=p_medico_new,
           Facultad_ID=p_facultad_new
     WHERE Medico_ID=p_medico_old
       AND Facultad_ID=p_facultad_old;
    COMMIT;
END$$
DELIMITER ;


/* DELETE */

DROP PROCEDURE sp_facultad_medicos_delete;
DELIMITER $$
CREATE PROCEDURE sp_facultad_medicos_delete(
    IN p_medico VARCHAR(10),
    IN p_facultad VARCHAR(10)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        INSERT INTO errores(nombre_tabla,codigo_error,mensaje)
        VALUES('facultad_medicos',28,'Error al eliminar relacion');
        ROLLBACK;
    END;

    START TRANSACTION;
    DELETE FROM facultad_medicos
     WHERE Medico_ID=p_medico
       AND Facultad_ID=p_facultad;
    COMMIT;
END$$
DELIMITER ;


/* ERRORES */

CREATE TABLE errores (
    id_error INT AUTO_INCREMENT PRIMARY KEY,
    nombre_tabla VARCHAR(50),
    codigo_error INT,
    mensaje VARCHAR(200),
    fecha_hora DATETIME DEFAULT CURRENT_TIMESTAMP
);

/* FUNCIONES A RETORNAR */

/* Número de doctores por especialidad */

DROP PROCEDURE sp_doctores_por_especialidad;
DELIMITER $$

CREATE PROCEDURE sp_doctores_por_especialidad(
    IN p_especialidad VARCHAR(50)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error(
            'medicos',
            201,
            'Error al calcular doctores por especialidad'
        );
    END;

    SELECT COUNT(*) AS Total_Doctor
    FROM medicos
    WHERE Especialidad = p_especialidad;
END$$

DELIMITER ;

CALL sp_doctores_por_especialidad('Cardiología');


/* Total pacientes atendidos por un médico */

DROP PROCEDURE sp_total_pacientes_por_medico;
DELIMITER $$

CREATE PROCEDURE sp_total_pacientes_por_medico(
    IN p_medico VARCHAR(10)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error(
            'citas',
            202,
            'Error al calcular total pacientes por medico'
        );
    END;

    SELECT COUNT(DISTINCT Paciente_ID) AS Total_Pacientes
    FROM citas
    WHERE Medico_ID = p_medico;
END$$

DELIMITER ;

CALL sp_total_pacientes_por_medico('M-10');


/* Cantidad de pacientes atendidos dada una sede */

DROP PROCEDURE sp_total_pacientes_por_sede;
DELIMITER $$

CREATE PROCEDURE sp_total_pacientes_por_sede(
    IN p_sede VARCHAR(10)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error(
            'citas',
            203,
            'Error al calcular total pacientes por sede'
        );
    END;

    SELECT COUNT(DISTINCT Paciente_ID) AS Total_Pacientes
    FROM citas
    WHERE Sede_ID = p_sede;
END$$

DELIMITER ;


CALL sp_total_pacientes_por_sede('S01');

/* Procedimiento general de registro de errores */

DROP PROCEDURE sp_registrar_error;
DELIMITER $$

CREATE PROCEDURE sp_registrar_error(
    IN p_nombre_tabla VARCHAR(50),
    IN p_codigo_error INT,
    IN p_mensaje VARCHAR(200)
)
BEGIN
    INSERT INTO errores(nombre_tabla, codigo_error, mensaje, fecha_hora)
    VALUES(p_nombre_tabla, p_codigo_error, p_mensaje, NOW());
END$$

DELIMITER ;

CALL sp_registrar_error('pacientes', 999, 'Prueba Error');

/*  Definir los roles que usaran mi base de datos y crear permisos dependiendo de los patrones de uso */

/*  CREACION DE ROLES */

CREATE ROLE rol_admin;
CREATE ROLE rol_medico;
CREATE ROLE rol_recepcionista;
CREATE ROLE rol_auditor;

/*  PERMISOS DE MI BASE DE DATOS */

GRANT ALL PRIVILEGES 
ON clinica_universitaria.* 
TO rol_admin;

GRANT SELECT ON clinica_universitaria.pacientes TO rol_medico;
GRANT SELECT, INSERT, UPDATE ON clinica_universitaria.citas TO rol_medico;
GRANT SELECT ON clinica_universitaria.medicamentos TO rol_medico;

GRANT SELECT, INSERT ON clinica_universitaria.pacientes TO rol_recepcionista;
GRANT SELECT ON clinica_universitaria.citas TO rol_recepcionista;

GRANT SELECT ON clinica_universitaria.* TO rol_auditor;


/* Modificacion de los procedimientos almacenados y agregar PREPARE y EXECUTE y Los metodos de seguridad de manejo de errores.*/

/* PACIENTES */

/* CREATE */

DROP PROCEDURE sp_pacientes_create;
DELIMITER $$

CREATE PROCEDURE sp_pacientes_create(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_telefono VARCHAR(20)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('pacientes',501,'Error insert pacientes');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @id = p_id;
    SET @nom = p_nombre;
    SET @tel = p_telefono;

    SET @sql = 'INSERT INTO pacientes (Paciente_ID,Nombre,Telefono) VALUES (?,?,?)';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @id,@nom,@tel;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;

/* READ */

DROP PROCEDURE sp_pacientes_read;
DELIMITER $$

CREATE PROCEDURE sp_pacientes_read(
    IN p_id VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('pacientes',502,'Error select pacientes');
    END;

    SET @id = p_id;

    SET @sql = 'SELECT * FROM pacientes WHERE Paciente_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @id;
    DEALLOCATE PREPARE stmt;
END$$
DELIMITER ;


/* UPDATE */

DROP PROCEDURE sp_pacientes_update;
DELIMITER $$

CREATE PROCEDURE sp_pacientes_update(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_telefono VARCHAR(20)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('pacientes',503,'Error update pacientes');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @id = p_id;
    SET @nom = p_nombre;
    SET @tel = p_telefono;

    SET @sql = 'UPDATE pacientes SET Nombre=?,Telefono=? WHERE Paciente_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @nom,@tel,@id;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;


/* DELETE */

DROP PROCEDURE sp_pacientes_delete;
DELIMITER $$

CREATE PROCEDURE sp_pacientes_delete(
    IN p_id VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('pacientes',504,'Error delete pacientes');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @id = p_id;

    SET @sql = 'DELETE FROM pacientes WHERE Paciente_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @id;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;


/* MEDICOS */

/* CREATE */

DROP PROCEDURE sp_medicos_create;
DELIMITER $$

CREATE PROCEDURE sp_medicos_create(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_especialidad VARCHAR(50)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('medicos',601,'Error insert medicos');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @id = p_id;
    SET @nom = p_nombre;
    SET @esp = p_especialidad;

    SET @sql = 'INSERT INTO medicos (Medico_ID,Nombre,Especialidad) VALUES (?,?,?)';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @id,@nom,@esp;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;

/* READ */

DROP PROCEDURE  sp_medicos_read;
DELIMITER $$

CREATE PROCEDURE sp_medicos_read(
    IN p_id VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('medicos',602,'Error select medicos');
    END;

    SET @id = p_id;

    SET @sql = 'SELECT * FROM medicos WHERE Medico_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @id;
    DEALLOCATE PREPARE stmt;
END$$
DELIMITER ;

/* UPDATE */

DROP PROCEDURE sp_medicos_update;
DELIMITER $$

CREATE PROCEDURE sp_medicos_update(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_especialidad VARCHAR(50)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('medicos',603,'Error update medicos');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @id = p_id;
    SET @nom = p_nombre;
    SET @esp = p_especialidad;

    SET @sql = 'UPDATE medicos SET Nombre=?,Especialidad=? WHERE Medico_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @nom,@esp,@id;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;


/* DELETE */

DROP PROCEDURE sp_medicos_delete;
DELIMITER $$

CREATE PROCEDURE sp_medicos_delete(
    IN p_id VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('medicos',604,'Error delete medicos');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @id = p_id;

    SET @sql = 'DELETE FROM medicos WHERE Medico_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @id;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;


/* SEDES */

/* CREATE */

DROP PROCEDURE sp_sedes_create;
DELIMITER $$

CREATE PROCEDURE sp_sedes_create(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_direccion VARCHAR(100)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('sedes',701,'Error insert sedes');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @id = p_id;
    SET @nom = p_nombre;
    SET @dir = p_direccion;

    SET @sql = 'INSERT INTO sedes (Sede_ID,Nombre,Direccion) VALUES (?,?,?)';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @id,@nom,@dir;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;

/* READ */

DROP PROCEDURE IF EXISTS sp_sedes_read;
DELIMITER $$

CREATE PROCEDURE sp_sedes_read(
    IN p_id VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('sedes',702,'Error select sedes');
    END;

    SET @id = p_id;

    SET @sql = 'SELECT * FROM sedes WHERE Sede_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @id;
    DEALLOCATE PREPARE stmt;
END$$
DELIMITER ;

/* UPDATE */

DROP PROCEDURE sp_sedes_update;
DELIMITER $$

CREATE PROCEDURE sp_sedes_update(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_direccion VARCHAR(100)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('sedes',703,'Error update sedes');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @id = p_id;
    SET @nom = p_nombre;
    SET @dir = p_direccion;

    SET @sql = 'UPDATE sedes SET Nombre=?,Direccion=? WHERE Sede_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @nom,@dir,@id;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;

/* DELETE */

DROP PROCEDURE sp_sedes_delete;
DELIMITER $$

CREATE PROCEDURE sp_sedes_delete(
    IN p_id VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('sedes',704,'Error delete sedes');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @id = p_id;

    SET @sql = 'DELETE FROM sedes WHERE Sede_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @id;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;


/* FACULTADES */

/* CREATE */

DROP PROCEDURE sp_facultades_create;
DELIMITER $$

CREATE PROCEDURE sp_facultades_create(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_decano VARCHAR(50)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('facultades',801,'Error insert facultades');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @id = p_id;
    SET @nom = p_nombre;
    SET @dec = p_decano;

    SET @sql = 'INSERT INTO facultades (Facultad_ID,Nombre,Decano) VALUES (?,?,?)';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @id,@nom,@dec;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;


/* READ */

DROP PROCEDURE sp_facultades_read;
DELIMITER $$

CREATE PROCEDURE sp_facultades_read(
    IN p_id VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('facultades',802,'Error select facultades');
    END;

    SET @id = p_id;

    SET @sql = 'SELECT * FROM facultades WHERE Facultad_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @id;
    DEALLOCATE PREPARE stmt;
END$$
DELIMITER ;


/* UPDATE */

DROP PROCEDURE  sp_facultades_update;
DELIMITER $$

CREATE PROCEDURE sp_facultades_update(
    IN p_id VARCHAR(10),
    IN p_nombre VARCHAR(50),
    IN p_decano VARCHAR(50)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('facultades',803,'Error update facultades');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @id = p_id;
    SET @nom = p_nombre;
    SET @dec = p_decano;

    SET @sql = 'UPDATE facultades SET Nombre=?,Decano=? WHERE Facultad_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @nom,@dec,@id;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;

/* DELETE */
DROP PROCEDURE sp_facultades_delete;
DELIMITER $$

CREATE PROCEDURE sp_facultades_delete(
    IN p_id VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('facultades',804,'Error delete facultades');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @id = p_id;

    SET @sql = 'DELETE FROM facultades WHERE Facultad_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @id;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;

/* CITAS */

/* CREATE */

DROP PROCEDURE sp_citas_create;
DELIMITER $$

CREATE PROCEDURE sp_citas_create(
    IN p_cod VARCHAR(10),
    IN p_fecha DATE,
    IN p_diag VARCHAR(100),
    IN p_paciente VARCHAR(10),
    IN p_medico VARCHAR(10),
    IN p_sede VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('citas',901,'Error insert citas');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @cod = p_cod;
    SET @fec = p_fecha;
    SET @diag = p_diag;
    SET @pac = p_paciente;
    SET @med = p_medico;
    SET @sed = p_sede;

    SET @sql = 'INSERT INTO citas (Cod_Cita,Fecha,Diagnostico,Paciente_ID,Medico_ID,Sede_ID)
                VALUES (?,?,?,?,?,?)';

    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @cod,@fec,@diag,@pac,@med,@sed;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;

/* READ */

DROP PROCEDURE sp_citas_read;
DELIMITER $$

CREATE PROCEDURE sp_citas_read(
    IN p_cod VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('citas',902,'Error select citas');
    END;

    SET @cod = p_cod;

    SET @sql = 'SELECT * FROM citas WHERE Cod_Cita=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @cod;
    DEALLOCATE PREPARE stmt;
END$$
DELIMITER ;

/* UPDATE */

DROP PROCEDURE sp_citas_update;
DELIMITER $$

CREATE PROCEDURE sp_citas_update(
    IN p_cod VARCHAR(10),
    IN p_fecha DATE,
    IN p_diag VARCHAR(100),
    IN p_paciente VARCHAR(10),
    IN p_medico VARCHAR(10),
    IN p_sede VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('citas',903,'Error update citas');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @cod = p_cod;
    SET @fec = p_fecha;
    SET @diag = p_diag;
    SET @pac = p_paciente;
    SET @med = p_medico;
    SET @sed = p_sede;

    SET @sql = 'UPDATE citas 
                SET Fecha=?,Diagnostico=?,Paciente_ID=?,Medico_ID=?,Sede_ID=?
                WHERE Cod_Cita=?';

    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @fec,@diag,@pac,@med,@sed,@cod;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;


/* DELETE */

DROP PROCEDURE sp_citas_delete;
DELIMITER $$

CREATE PROCEDURE sp_citas_delete(
    IN p_cod VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('citas',904,'Error delete citas');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @cod = p_cod;

    SET @sql = 'DELETE FROM citas WHERE Cod_Cita=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @cod;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;

/* MEDICAMENTTOS */

/* CREATE */

DROP PROCEDURE sp_medicamentos_create;
DELIMITER $$

CREATE PROCEDURE sp_medicamentos_create(
    IN p_cod VARCHAR(10),
    IN p_medicamento VARCHAR(50),
    IN p_dosis VARCHAR(20)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('medicamentos',1001,'Error insert medicamentos');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @cod = p_cod;
    SET @med = p_medicamento;
    SET @dos = p_dosis;

    SET @sql = 'INSERT INTO medicamentos (Cod_Cita,Medicamento,Dosis)
                VALUES (?,?,?)';

    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @cod,@med,@dos;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;


/* READ */

DROP PROCEDURE IF EXISTS sp_medicamentos_read;
DELIMITER $$

CREATE PROCEDURE sp_medicamentos_read(
    IN p_cod VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('medicamentos',1002,'Error select medicamentos');
    END;

    SET @cod = p_cod;

    SET @sql = 'SELECT * FROM medicamentos WHERE Cod_Cita=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @cod;
    DEALLOCATE PREPARE stmt;
END$$
DELIMITER ;

/* UPDATE */

DROP PROCEDURE sp_medicamentos_update;
DELIMITER $$

CREATE PROCEDURE sp_medicamentos_update(
    IN p_cod VARCHAR(10),
    IN p_medicamento VARCHAR(50),
    IN p_dosis VARCHAR(20)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('medicamentos',1003,'Error update medicamentos');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @cod = p_cod;
    SET @med = p_medicamento;
    SET @dos = p_dosis;

    SET @sql = 'UPDATE medicamentos
                SET Dosis=?
                WHERE Cod_Cita=? AND Medicamento=?';

    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @dos,@cod,@med;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;

/* DELETE */

DROP PROCEDURE sp_medicamentos_delete;
DELIMITER $$

CREATE PROCEDURE sp_medicamentos_delete(
    IN p_cod VARCHAR(10),
    IN p_medicamento VARCHAR(50)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('medicamentos',1004,'Error delete medicamentos');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @cod = p_cod;
    SET @med = p_medicamento;

    SET @sql = 'DELETE FROM medicamentos
                WHERE Cod_Cita=? AND Medicamento=?';

    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @cod,@med;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;


/* FACULTAD_MEDICOS */

/* CREATE */

DROP PROCEDURE sp_facultad_medicos_create;
DELIMITER $$

CREATE PROCEDURE sp_facultad_medicos_create(
    IN p_medico VARCHAR(10),
    IN p_facultad VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('facultad_medicos',1101,'Error insert relacion');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @med = p_medico;
    SET @fac = p_facultad;

    SET @sql = 'INSERT INTO facultad_medicos (Medico_ID,Facultad_ID)
                VALUES (?,?)';

    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @med,@fac;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;


/* READ */

DROP PROCEDURE sp_facultad_medicos_read;
DELIMITER $$

CREATE PROCEDURE sp_facultad_medicos_read(
    IN p_medico VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('facultad_medicos',1102,'Error select relacion');
    END;

    SET @med = p_medico;

    SET @sql = 'SELECT * FROM facultad_medicos WHERE Medico_ID=?';
    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @med;
    DEALLOCATE PREPARE stmt;
END$$
DELIMITER ;



/* UPDATE */


DROP PROCEDURE  sp_facultad_medicos_update;
DELIMITER $$

CREATE PROCEDURE sp_facultad_medicos_update(
    IN p_medico_old VARCHAR(10),
    IN p_facultad_old VARCHAR(10),
    IN p_medico_new VARCHAR(10),
    IN p_facultad_new VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('facultad_medicos',1103,'Error update relacion');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @med_old = p_medico_old;
    SET @fac_old = p_facultad_old;
    SET @med_new = p_medico_new;
    SET @fac_new = p_facultad_new;

    SET @sql = 'UPDATE facultad_medicos
                SET Medico_ID=?,Facultad_ID=?
                WHERE Medico_ID=? AND Facultad_ID=?';

    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @med_new,@fac_new,@med_old,@fac_old;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;

/* DELETE */

DROP PROCEDURE sp_facultad_medicos_delete;
DELIMITER $$

CREATE PROCEDURE sp_facultad_medicos_delete(
    IN p_medico VARCHAR(10),
    IN p_facultad VARCHAR(10)
)
SQL SECURITY DEFINER
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        CALL sp_registrar_error('facultad_medicos',1104,'Error delete relacion');
        ROLLBACK;
    END;

    START TRANSACTION;

    SET @med = p_medico;
    SET @fac = p_facultad;

    SET @sql = 'DELETE FROM facultad_medicos
                WHERE Medico_ID=? AND Facultad_ID=?';

    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @med,@fac;
    DEALLOCATE PREPARE stmt;

    COMMIT;
END$$
DELIMITER ;


/* Trigger de validación para pacientes(nombre y teléfono). */

/* INSERT */
/* El 45000 Es para que Lance un error personalizado, Cancelar la operación, Mantiene integridad de datos */
DROP TRIGGER IF EXISTS trg_pacientes_validacion_insert;
DELIMITER $$

CREATE TRIGGER trg_pacientes_validacion_insert
BEFORE INSERT ON pacientes
FOR EACH ROW
BEGIN
    -- Validar nombre
    IF NEW.Nombre IS NULL OR TRIM(NEW.Nombre) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El nombre del paciente no puede estar vacío';
    END IF;

    -- Validar telefono
    IF NEW.Telefono IS NULL OR TRIM(NEW.Telefono) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El telefono no puede estar vacío';
    END IF;

    -- Validar formato telefono (solo numeros, 7-15 digitos)
    IF NEW.Telefono NOT REGEXP '^[0-9]{7,15}$' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Telefono invalido. Debe contener solo numeros (7-15 digitos)';
    END IF;

END$$

DELIMITER ;

/* UPDATE */

DROP TRIGGER IF EXISTS trg_pacientes_validacion_update;
DELIMITER $$

CREATE TRIGGER trg_pacientes_validacion_update
BEFORE UPDATE ON pacientes
FOR EACH ROW
BEGIN
    IF NEW.Nombre IS NULL OR TRIM(NEW.Nombre) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El nombre del paciente no puede estar vacío';
    END IF;

    IF NEW.Telefono IS NULL OR TRIM(NEW.Telefono) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El telefono no puede estar vacío';
    END IF;

    IF NEW.Telefono NOT REGEXP '^[0-9]{7,15}$' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Telefono invalido';
    END IF;

END$$

DELIMITER ;

/* PRUEBAS FUNCIONAL, Probamos algo incorrecto para que el la prueba del telefono sea invalida */


INSERT INTO pacientes VALUES ('P100','', '1234567');
INSERT INTO pacientes VALUES ('P101','Carlos','abc123');


/* Validar que la fecha de la cita no sea futura. */

/* INSERT */

DROP TRIGGER IF EXISTS trg_citas_validar_fecha_insert;
DELIMITER $$

CREATE TRIGGER trg_citas_validar_fecha_insert
BEFORE INSERT ON citas
FOR EACH ROW
BEGIN
    IF NEW.Fecha > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se permite registrar citas con fecha futura';
    END IF;
END$$

DELIMITER ;

/* UPDATE */

DROP TRIGGER IF EXISTS trg_citas_validar_fecha_update;
DELIMITER $$

CREATE TRIGGER trg_citas_validar_fecha_update
BEFORE UPDATE ON citas
FOR EACH ROW
BEGIN
    IF NEW.Fecha > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se permite actualizar a una fecha futura';
    END IF;
END$$

DELIMITER ;

/* PRUEBA DE VALIDACION */

INSERT INTO citas VALUES ('C100', '2030-01-01', 'Prueba', 'P01', 'M01', 'S01');


/* Generar informe que se actualice diario donde se muestre
sede, medico y el numero de pacientes por día. (crear tabla con datos resultantes) */

CREATE TABLE informe_diario (
    fecha DATE,
    sede VARCHAR(50),
    medico VARCHAR(50),
    total_pacientes INT,
    PRIMARY KEY (fecha, sede, medico)
);
/* PROCEDIMIENTO QUE GENERA EL INFORME */
/* BORRA EL DIA ACTUAL SI EL REGISTRO EXISTE, HE INSERTA LOS DATOS NUEVOS AGRUPADOS */

DROP PROCEDURE IF EXISTS sp_generar_informe_diario;
DELIMITER $$

CREATE PROCEDURE sp_generar_informe_diario()
BEGIN
    -- Eliminar datos del día actual si ya existen
    DELETE FROM informe_diario
    WHERE fecha = CURDATE();

    -- Insertar datos agrupados
    INSERT INTO informe_diario (fecha, sede, medico, total_pacientes)
    SELECT 
        c.Fecha,
        s.Nombre,
        m.Nombre,
        COUNT(DISTINCT c.Paciente_ID)
    FROM citas c
    JOIN sedes s ON c.Sede_ID = s.Sede_ID
    JOIN medicos m ON c.Medico_ID = m.Medico_ID
    WHERE c.Fecha = CURDATE()
    GROUP BY c.Fecha, s.Nombre, m.Nombre;
END$$

DELIMITER ;

/* ACTIVADOR EL PROGRAMA DE EVENTOS */

SET GLOBAL event_scheduler = ON;

/* CREACION DE EVENTOS QUE SE EJECUTE DIARIAMENTE */
DROP EVENT IF EXISTS ev_informe_diario;
DELIMITER $$

CREATE EVENT ev_informe_diario
ON SCHEDULE EVERY 1 DAY
STARTS CURRENT_TIMESTAMP
DO
BEGIN
    CALL sp_generar_informe_diario();
END$$

DELIMITER ;

/* PRUEBA DE VALIDACION */

CALL sp_generar_informe_diario();
SELECT * FROM informe_diario;


/* VISTAS */


/* Una vista donde muestre medico, facultad y especialidad pero identificar en como interactúan esas tres entidades  */

CREATE OR REPLACE VIEW vw_medico_facultad AS
SELECT 
    m.Medico_ID,
    m.Nombre AS medico,
    m.Especialidad,
    f.Facultad_ID,
    f.Nombre AS facultad,
    f.Decano
FROM medicos m
JOIN facultad_medicos fm 
    ON m.Medico_ID = fm.Medico_ID
JOIN facultades f 
    ON fm.Facultad_ID = f.Facultad_ID;

SELECT * FROM vw_medico_facultad;


/* Vista donde muestre el numero de pacientes por medicamento */

CREATE OR REPLACE VIEW vw_pacientes_por_medicamento AS
SELECT 
    m.Medicamento,
    COUNT(DISTINCT c.Paciente_ID) AS total_pacientes
FROM medicamentos m
JOIN citas c 
    ON m.Cod_Cita = c.Cod_Cita
GROUP BY m.Medicamento;

SELECT * FROM vw_pacientes_por_medicamento;

/* Particiones */
/* 
La tabla citas fue seleccionada para particionamiento debido a que:
Es la tabla con mayor crecimiento en el sistema clínico.
Las consultas frecuentes se realizan por rangos de fecha (reportes diarios, mensuales y anuales).
Permite optimizar búsquedas históricas mediante particionamiento por rango de año.
Reduce el escaneo completo de la tabla (Full Table Scan).
Mejora el rendimiento en consultas analíticas y reportes.

 */

CREATE TABLE citas_particionadas (
    Cod_Cita VARCHAR(10),
    Fecha DATE NOT NULL,
    Diagnostico VARCHAR(100),
    Paciente_ID VARCHAR(10),
    Medico_ID VARCHAR(10),
    Sede_ID VARCHAR(10),

    PRIMARY KEY (Cod_Cita, Fecha)
)
PARTITION BY RANGE (YEAR(Fecha)) (
    PARTITION p2023 VALUES LESS THAN (2024),
    PARTITION p2024 VALUES LESS THAN (2025),
    PARTITION p2025 VALUES LESS THAN (2026),
    PARTITION pFuture VALUES LESS THAN MAXVALUE
);