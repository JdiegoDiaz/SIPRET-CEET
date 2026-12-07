# SIPRET-CEET

**Sistema de Préstamo y Control de Equipos Tecnológicos**

Caso de Estudio 2 \| Programa Análisis y Desarrollo de Software (ADSO 228118) \| IV Trimestre \| SENA CEET, Bogotá D.C.

**Aprendiz:** Juan Diego Díaz Navas \| **Ficha:** 3388486

## Descripción

El almacén de recursos audiovisuales presta portátiles, proyectores, tabletas, cámaras y kits de red a aprendices e instructores, y hoy lo hace en planillas de papel. Esto causa extravío de registros, desconocimiento de la disponibilidad en tiempo real y dificultad para identificar responsables de devoluciones tardías o daños.

SIPRET-CEET modela la base de datos, las reglas de disponibilidad, los permisos por rol y las interfaces de un sistema que garantiza la trazabilidad de cada equipo, desde la solicitud hasta la devolución y verificación de su estado.

## Tecnologías

- MySQL 8 y MySQL Workbench (modelo, DDL, DML y permisos)
- Figma / Stitch (mockups)
- Git y GitHub (control de versiones)

## Estructura del repositorio

```
SIPRET-CEET/
├── docs/       Requerimientos (IEEE 830 simplificado), modelo relacional,
│               diccionario de datos y evidencias de ejecución SQL
├── sql/
│   ├── 01_estructura_ddl.sql          Base de datos, tablas, restricciones e índices
│   ├── 02_datos_y_consultas_dml.sql   Datos de prueba y consultas
│   └── 03_roles_permisos.sql          Usuarios de MySQL y privilegios por rol (DCL)
├── mockups/    Interfaces: login y pantallas principales por rol
└── README.md
```

## Modelo de datos

Base de datos `bd_prestamo_equipos`, con 6 tablas en tercera forma normal (3FN):

| Tabla | Descripción |
| --- | --- |
| `roles` | Roles del sistema (Administrador, Responsable de Almacén, Usuario) |
| `usuarios` | Aprendices e instructores, con estado Activo o Sancionado |
| `categorias_equipo` | Portátil, proyector, tableta, cámara, kit de red |
| `equipos` | Inventario con placa SENA, serial y estado operativo |
| `prestamos` | Solicitud de préstamo: fechas, ambiente de destino, solicitante y responsable |
| `detalle_prestamo` | Equipos de cada préstamo y su estado físico al devolverse (resuelve la relación N:M) |

## Reglas de negocio

1. Un equipo solo se presta si su estado es exactamente `Disponible`.
2. Un usuario con préstamos vencidos o sancionado no puede registrar nuevas solicitudes.
3. Al confirmar un préstamo, el equipo pasa a `Prestado`. Al devolverlo pasa a `Disponible`, o a `En Mantenimiento` si reporta falla.
4. No se puede eliminar un equipo con historial de préstamos (integridad referencial).

## Cómo ejecutarlo

1. Abre MySQL Workbench y conéctate como `root`.
2. Ejecuta los scripts de `sql/` en este orden:
    1. `01_estructura_ddl.sql`
    2. `02_datos_y_consultas_dml.sql`
    3. `03_roles_permisos.sql`
3. Si ya existe la base de datos, elimínala antes con `DROP DATABASE bd_prestamo_equipos;`.

## Roles y permisos

| Rol | Alcance |
| --- | --- |
| Administrador | Gestiona inventario, categorías y usuarios; consulta reportes |
| Responsable de Almacén | Registra préstamos y devoluciones; actualiza el estado de los equipos |
| Usuario | Consulta el catálogo y registra solicitudes |

| **Módulo (tabla)** | **Administrador** | **Responsable de Almacén** | **Usuario** |
| --- | --- | --- | --- |
| Roles (`roles`) | R | - | - |
| Categorías (`categorias_equipo`) | C R U D | R | R |
| Inventario (`equipos`) | C R U D | R U | R |
| Usuarios (`usuarios`) | C R U D | R | - |
| Préstamos (`prestamos`) | R | C R U | C R |
| Detalle de préstamo (`detalle_prestamo`) | R | C R U | C R |

C = Crear (INSERT) · 

R = Leer (SELECT) · 

U = Actualizar (UPDATE) · 

D = Eliminar (DELETE) · - = sin acceso.

Los usuarios de MySQL y sus privilegios (`CREATE USER` y `GRANT`) están en `sql/03_roles_permisos.sql`. Las contraseñas de ese script son solo de práctica.

## Control de versiones

- `main`: versión estable.
- `desarrollo`: rama de trabajo, con un commit por entregable.
