-- Dueño de ejemplo: Tizón es el ternero que el ganadero le regaló a su nieto David.
INSERT INTO duenos (finca_id, nombre)
SELECT f.id, 'David' FROM fincas f WHERE f.nombre = 'La Esperanza';

UPDATE animales a SET dueno_id = d.id
FROM duenos d JOIN fincas f ON f.id = d.finca_id AND f.nombre = 'La Esperanza'
WHERE d.nombre = 'David' AND a.finca_id = f.id AND a.codigo_arete = 'CO-0231';
