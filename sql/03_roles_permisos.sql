#DCL

USE bd_prestamo_equipos;

#Limpieza (permite ejecutar el script varias veces)

DROP USER IF EXISTS 'administrador_sipret'@'localhost';

DROP USER IF EXISTS 'almacen_sipret'@'localhost';

DROP USER IF EXISTS 'usuario_sipret'@'localhost';

#Creación de usuarios (una contraseña de práctica por cada rol)

CREATE USER 'administrador_sipret'@'localhost' IDENTIFIED BY 'Admin_2026*';

CREATE USER 'almacen_sipret'@'localhost' IDENTIFIED BY 'Almacen_2026*';

CREATE USER 'usuario_sipret'@'localhost' IDENTIFIED BY 'Usuario_2026*';

#ADMINISTRADOR: gestiona inventario, categorías y usuarios; consulta reportes

GRANT SELECT

ON bd_prestamo_equipos.roles

TO 'administrador_sipret'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE

ON bd_prestamo_equipos.categorias_equipo

TO 'administrador_sipret'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE

ON bd_prestamo_equipos.equipos

TO 'administrador_sipret'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE

ON bd_prestamo_equipos.usuarios

TO 'administrador_sipret'@'localhost';

GRANT SELECT

ON bd_prestamo_equipos.prestamos

TO 'administrador_sipret'@'localhost';

GRANT SELECT

ON bd_prestamo_equipos.detalle_prestamo

TO 'administrador_sipret'@'localhost';

#RESPONSABLE DE ALMACÉN: registra préstamos y devoluciones, actualiza el estado de los equipos

GRANT SELECT

ON bd_prestamo_equipos.categorias_equipo

TO 'almacen_sipret'@'localhost';

GRANT SELECT, UPDATE

ON bd_prestamo_equipos.equipos

TO 'almacen_sipret'@'localhost';

GRANT SELECT

ON bd_prestamo_equipos.usuarios

TO 'almacen_sipret'@'localhost';

GRANT SELECT, INSERT, UPDATE

ON bd_prestamo_equipos.prestamos

TO 'almacen_sipret'@'localhost';

GRANT SELECT, INSERT, UPDATE

ON bd_prestamo_equipos.detalle_prestamo

TO 'almacen_sipret'@'localhost';

#USUARIO (aprendiz o instructor): consulta el catálogo y registra solicitudes

GRANT SELECT

ON bd_prestamo_equipos.categorias_equipo

TO 'usuario_sipret'@'localhost';

GRANT SELECT

ON bd_prestamo_equipos.equipos

TO 'usuario_sipret'@'localhost';

GRANT SELECT, INSERT

ON bd_prestamo_equipos.prestamos

TO 'usuario_sipret'@'localhost';

GRANT SELECT, INSERT

ON bd_prestamo_equipos.detalle_prestamo

TO 'usuario_sipret'@'localhost';

#Verificación de privilegios

SHOW GRANTS FOR 'administrador_sipret'@'localhost';

SHOW GRANTS FOR 'almacen_sipret'@'localhost';

SHOW GRANTS FOR 'usuario_sipret'@'localhost';

/*#Prueba de restricción: conectado como usuario_sipret, esto debe FALLAR (error 1142)

DELETE FROM equipos WHERE id_equipo = 1;*/
