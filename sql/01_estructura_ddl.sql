#DDL

CREATE DATABASE bd_prestamo_equipos;

USE bd_prestamo_equipos;

CREATE TABLE roles (
	id_rol INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	nombre VARCHAR(50) NOT NULL UNIQUE,
	descripcion VARCHAR(255)
);

CREATE TABLE categorias_equipo (
	id_categoria INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	nombre VARCHAR(50) NOT NULL UNIQUE,
	descripcion VARCHAR(255)
);

CREATE TABLE usuarios (
	id_usuario INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	documento VARCHAR(20) NOT NULL UNIQUE,
	nombres VARCHAR(100) NOT NULL,
	apellidos VARCHAR(100) NOT NULL,
	correo VARCHAR(150) NOT NULL UNIQUE,
	telefono VARCHAR(20),
	tipo_usuario ENUM('Aprendiz', 'Instructor') NOT NULL,
	estado ENUM('Activo', 'Sancionado') NOT NULL DEFAULT 'Activo',
	id_rol INT NOT NULL,
	CONSTRAINT fk_usuarios_rol
	FOREIGN KEY (id_rol)
	REFERENCES roles (id_rol)
);

CREATE TABLE equipos (
	id_equipo INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	placa_sena VARCHAR(30) NOT NULL UNIQUE,
	serial VARCHAR(60) NOT NULL UNIQUE,
	marca VARCHAR(60) NOT NULL,
	modelo VARCHAR(80) NOT NULL,
	estado ENUM('Disponible', 'Prestado', 'En Mantenimiento', 'Dado de Baja') NOT NULL DEFAULT 'Disponible',
	id_categoria INT NOT NULL,
	CONSTRAINT fk_equipos_categoria
	FOREIGN KEY (id_categoria)
	REFERENCES categorias_equipo (id_categoria)
);

CREATE TABLE prestamos (
	id_prestamo INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	fecha_prestamo DATETIME NOT NULL,
	fecha_estimada_devolucion DATETIME NOT NULL,
	fecha_devolucion_real DATETIME,
	ambiente_destino VARCHAR(100) NOT NULL,
	observaciones VARCHAR(500),
	estado ENUM('Activo', 'Devuelto', 'Vencido') NOT NULL DEFAULT 'Activo',
	id_usuario INT NOT NULL,
	id_responsable INT NOT NULL,
	CONSTRAINT fk_prestamos_solicitante
	FOREIGN KEY (id_usuario)
	REFERENCES usuarios (id_usuario),
	CONSTRAINT fk_prestamos_responsable
	FOREIGN KEY (id_responsable)
	REFERENCES usuarios (id_usuario)
);

CREATE TABLE detalle_prestamo (
	id_detalle INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	id_prestamo INT NOT NULL,
	id_equipo INT NOT NULL,
	estado_fisico_retorno ENUM('Óptimo', 'Con novedad leve', 'Dañado'),
	CONSTRAINT fk_detalle_prestamo
	FOREIGN KEY (id_prestamo)
	REFERENCES prestamos (id_prestamo),
	CONSTRAINT fk_detalle_equipo
	FOREIGN KEY (id_equipo)
	REFERENCES equipos (id_equipo)
);

DESCRIBE prestamos;
CREATE INDEX idx_equipos_estado ON equipos (estado);
CREATE INDEX idx_prestamos_estado ON prestamos (estado);
