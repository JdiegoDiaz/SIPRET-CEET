#DML

USE bd_prestamo_equipos;

#INSERT: datos de prueba

INSERT INTO roles (nombre, descripcion)

VALUES
('Administrador', 'Gestiona inventario, usuarios y reportes'),
('Responsable de Almacén', 'Entrega, recibe y verifica los equipos'),
('Usuario', 'Aprendiz o instructor que solicita préstamos');

INSERT INTO categorias_equipo (nombre, descripcion)

VALUES
('Portátil', 'Computadores portátiles'),
('Proyector multimedia', 'Videoproyectores'),
('Tableta', 'Tabletas digitales'),
('Cámara', 'Cámaras fotográficas y de video'),
('Kit de red', 'Equipos para prácticas de redes');

INSERT INTO usuarios (documento, nombres, apellidos, correo, telefono, tipo_usuario, estado, id_rol)

VALUES
('1001001001', 'Carlos', 'Pérez', 'carlos.perez@sena.edu.co', '3001112233', 'Instructor', 'Activo', 1),
('1001001002', 'Laura', 'Gómez', 'laura.gomez@sena.edu.co', '3004445566', 'Instructor', 'Activo', 2),
('1001001003', 'Andrés', 'Rojas', 'andres.rojas@sena.edu.co', '3007778899', 'Instructor', 'Activo', 2),
('1002002001', 'María Fernanda', 'Torres', 'maria.torres@soy.sena.edu.co', '3101234567', 'Aprendiz', 'Activo', 3),
('1002002002', 'Santiago', 'Herrera', 'santiago.herrera@soy.sena.edu.co', '3112345678', 'Aprendiz', 'Activo', 3),
('1002002003', 'Valentina', 'Ruiz', 'valentina.ruiz@soy.sena.edu.co', '3123456789', 'Aprendiz', 'Activo', 3),
('1002002004', 'Camilo', 'Ortiz', 'camilo.ortiz@soy.sena.edu.co', '3134567890', 'Aprendiz', 'Activo', 3),
('1003003001', 'Diana', 'Salazar', 'diana.salazar@sena.edu.co', '3145678901', 'Instructor', 'Activo', 3),
('1003003002', 'Miguel Ángel', 'Vargas', 'miguel.vargas@sena.edu.co', '3156789012', 'Instructor', 'Activo', 3),
('1002002005', 'Paola', 'Jiménez', 'paola.jimenez@soy.sena.edu.co', '3167890123', 'Aprendiz', 'Sancionado', 3);

INSERT INTO equipos (placa_sena, serial, marca, modelo, estado, id_categoria)

VALUES
('SENA-PT-001', 'SN-LEN-0001', 'Lenovo', 'ThinkPad E14', 'Disponible', 1),
('SENA-PT-002', 'SN-LEN-0002', 'Lenovo', 'ThinkPad E14', 'Disponible', 1),
('SENA-PT-003', 'SN-HP-0003', 'HP', 'ProBook 450 G9', 'Prestado', 1),
('SENA-PT-004', 'SN-HP-0004', 'HP', 'ProBook 450 G9', 'Prestado', 1),
('SENA-PT-005', 'SN-DEL-0005', 'Dell', 'Latitude 3420', 'Disponible', 1),
('SENA-PY-001', 'SN-EPS-0006', 'Epson', 'PowerLite X49', 'Prestado', 2),
('SENA-PY-002', 'SN-EPS-0007', 'Epson', 'PowerLite X49', 'Disponible', 2),
('SENA-PY-003', 'SN-BEN-0008', 'BenQ', 'MS550', 'Disponible', 2),
('SENA-TB-001', 'SN-SAM-0009', 'Samsung', 'Galaxy Tab A8', 'Disponible', 3),
('SENA-TB-002', 'SN-SAM-0010', 'Samsung', 'Galaxy Tab A8', 'Prestado', 3),
('SENA-TB-003', 'SN-LEN-0011', 'Lenovo', 'Tab M10', 'Disponible', 3),
('SENA-CM-001', 'SN-CAN-0012', 'Canon', 'EOS Rebel T7', 'En Mantenimiento', 4),
('SENA-CM-002', 'SN-SON-0013', 'Sony', 'Alpha ZV-E10', 'Disponible', 4),
('SENA-KR-001', 'SN-TPL-0014', 'TP-Link', 'Kit Red TL-SG108', 'Disponible', 5),
('SENA-KR-002', 'SN-TPL-0015', 'TP-Link', 'Kit Red TL-SG108', 'Dado de Baja', 5);

INSERT INTO prestamos (fecha_prestamo, fecha_estimada_devolucion, fecha_devolucion_real, ambiente_destino, observaciones, estado, id_usuario, id_responsable)

VALUES
('2026-11-10 08:00:00', '2026-11-10 12:00:00', '2026-11-10 11:50:00', 'Ambiente 301', 'Clase de programación', 'Devuelto', 4, 2),
('2026-11-12 09:00:00', '2026-11-12 13:00:00', '2026-11-12 12:45:00', 'Auditorio', 'Presentación de proyecto', 'Devuelto', 8, 2),
('2026-11-17 07:00:00', '2026-11-17 12:00:00', '2026-11-18 08:30:00', 'Ambiente 205', 'Trabajo de campo', 'Devuelto', 5, 3),
('2026-11-24 10:00:00', '2026-11-24 16:00:00', '2026-11-24 15:40:00', 'Ambiente 102', 'Práctica de fotografía', 'Devuelto', 6, 3),
('2026-11-27 08:00:00', '2026-11-27 14:00:00', '2026-11-27 13:55:00', 'Laboratorio de redes', 'Práctica de cableado', 'Devuelto', 4, 2),
('2026-12-05 14:00:00', '2026-12-08 18:00:00', NULL, 'Auditorio', 'Evento institucional', 'Activo', 7, 2),
('2026-11-30 08:00:00', '2026-12-02 12:00:00', NULL, 'Ambiente 410', 'Capacitación', 'Vencido', 9, 3),
('2026-12-06 08:30:00', '2026-12-09 18:00:00', NULL, 'Ambiente 301', 'Clase de aplicaciones móviles', 'Activo', 5, 3);

INSERT INTO detalle_prestamo (id_prestamo, id_equipo, estado_fisico_retorno)

VALUES
(1, 1, 'Óptimo'),
(2, 6, 'Óptimo'),
(3, 9, 'Con novedad leve'),
(4, 12, 'Dañado'),
(5, 1, 'Óptimo'),
(5, 14, 'Óptimo'),
(6, 3, NULL),
(6, 6, NULL),
(7, 4, NULL),
(8, 10, NULL);

SELECT * FROM roles;

SELECT * FROM categorias_equipo;

SELECT * FROM usuarios;

SELECT * FROM equipos;

SELECT * FROM prestamos;

SELECT * FROM detalle_prestamo;

#CONSULTA 1: equipos disponibles agrupados por categoría

SELECT
cat.nombre AS Categoria,
eq.placa_sena AS Codigo,
eq.marca AS Marca,
eq.modelo AS Modelo
FROM equipos eq
INNER JOIN categorias_equipo cat
ON cat.id_categoria = eq.id_categoria
WHERE eq.estado = 'Disponible'
ORDER BY cat.nombre;

SELECT
cat.nombre AS Categoria,
COUNT(*) AS Equipos_Disponibles
FROM equipos eq
INNER JOIN categorias_equipo cat
ON cat.id_categoria = eq.id_categoria
WHERE eq.estado = 'Disponible'
GROUP BY cat.nombre;

#CONSULTA 2: préstamos activos o vencidos (JOIN multitabla)

SELECT
CONCAT(u.nombres, ' ', u.apellidos) AS Solicitante,
eq.placa_sena AS Codigo_Equipo,
eq.marca AS Marca,
p.fecha_prestamo AS Fecha_Prestamo,
p.fecha_estimada_devolucion AS Fecha_Estimada_Devolucion,
p.estado AS Estado_Prestamo
FROM prestamos p
INNER JOIN usuarios u
ON u.id_usuario = p.id_usuario
INNER JOIN detalle_prestamo d
ON d.id_prestamo = p.id_prestamo
INNER JOIN equipos eq
ON eq.id_equipo = d.id_equipo
WHERE p.estado IN ('Activo', 'Vencido');

#CONSULTA 3: equipos y categorías más solicitados

SELECT
eq.placa_sena AS Codigo,
eq.marca AS Marca,
eq.modelo AS Modelo,
COUNT(d.id_detalle) AS Veces_Prestado
FROM equipos eq
INNER JOIN detalle_prestamo d
ON d.id_equipo = eq.id_equipo
GROUP BY eq.id_equipo, eq.placa_sena, eq.marca, eq.modelo
ORDER BY Veces_Prestado DESC;

SELECT
cat.nombre AS Categoria,
COUNT(d.id_detalle) AS Veces_Prestada
FROM detalle_prestamo d
INNER JOIN equipos eq
ON eq.id_equipo = d.id_equipo
INNER JOIN categorias_equipo cat
ON cat.id_categoria = eq.id_categoria
GROUP BY cat.nombre
ORDER BY Veces_Prestada DESC;

#CONSULTA 4: préstamos vencidos sin devolver (filtro por fecha)

SELECT
p.id_prestamo AS Prestamo,
CONCAT(u.nombres, ' ', u.apellidos) AS Solicitante,
p.fecha_estimada_devolucion AS Fecha_Estimada,
DATEDIFF(NOW(), p.fecha_estimada_devolucion) AS Dias_Retraso
FROM prestamos p
INNER JOIN usuarios u
ON u.id_usuario = p.id_usuario
WHERE p.fecha_devolucion_real IS NULL
AND p.fecha_estimada_devolucion < NOW();

#CONSULTA 5: equipos que nunca han sido prestados (LEFT JOIN)

SELECT
eq.placa_sena AS Codigo,
eq.marca AS Marca,
eq.modelo AS Modelo,
eq.estado AS Estado
FROM equipos eq
LEFT JOIN detalle_prestamo d
ON d.id_equipo = eq.id_equipo
WHERE d.id_detalle IS NULL;

#INSERT: nueva solicitud de préstamo (Diana solicita el portátil 2)

SELECT id_equipo, placa_sena, estado FROM equipos WHERE id_equipo = 2;

INSERT INTO prestamos (fecha_prestamo, fecha_estimada_devolucion, ambiente_destino, observaciones, id_usuario, id_responsable)
VALUES
('2026-12-06 08:00:00', '2026-12-10 08:00:00', 'Ambiente 205', 'Taller de bases de datos', 8, 2);

INSERT INTO detalle_prestamo (id_prestamo, id_equipo)
VALUES
(9, 2);

UPDATE equipos
SET estado = 'Prestado'
WHERE id_equipo = 2;
SELECT id_equipo, placa_sena, estado FROM equipos WHERE id_equipo = 2;

#UPDATE: flujo completo de devolución (préstamo 6: equipos 3 y 6)

SELECT id_prestamo, estado, fecha_devolucion_real FROM prestamos WHERE id_prestamo = 6;

SELECT id_equipo, placa_sena, estado FROM equipos WHERE id_equipo IN (3, 6);

UPDATE prestamos
SET fecha_devolucion_real = NOW(),
estado = 'Devuelto'
WHERE id_prestamo = 6;

UPDATE detalle_prestamo
SET estado_fisico_retorno = 'Óptimo'
WHERE id_prestamo = 6;

UPDATE equipos
SET estado = 'Disponible'
WHERE id_equipo IN (3, 6);

SELECT id_prestamo, estado, fecha_devolucion_real FROM prestamos WHERE id_prestamo = 6;

SELECT id_equipo, placa_sena, estado FROM equipos WHERE id_equipo IN (3, 6);

#UPDATE: sancionar al usuario con préstamo vencido (Miguel Ángel Vargas)

UPDATE usuarios
SET estado = 'Sancionado'
WHERE id_usuario = 9;
SELECT id_usuario, nombres, apellidos, estado FROM usuarios WHERE id_usuario = 9;

#DELETE: eliminar un equipo SIN historial (equipo 15, dado de baja)

DELETE FROM equipos
WHERE id_equipo = 15;

SELECT * FROM equipos;

/*#DELETE: prueba de integridad referencial (ejecutar SOLO esta línea; debe FALLAR con error 1451)

DELETE FROM equipos

WHERE id_equipo = 1;*/