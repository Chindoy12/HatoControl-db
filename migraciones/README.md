# Migraciones

Scripts SQL que crean y cambian las tablas. Flyway los aplica en orden y no repite los ya aplicados.

- Nombre: `V<número>__<descripcion>.sql`, por ejemplo `V1__crear_tablas.sql`.
- Un script aplicado no se edita: cada cambio va en un script nuevo con el número siguiente.
- Las tablas siguen el diagrama entidad-relación de la Fase 3.
- Los números 100 en adelante: `V100` y `V102` son datos de prueba (carpeta `datos-prueba`) y `V101__duenos.sql` es un cambio de tablas. Desde la 100, cada script nuevo, sea de tablas o de datos, lleva un número mayor que todos los anteriores, para que Flyway lo acepte en las bases que ya tienen los datos de prueba.
