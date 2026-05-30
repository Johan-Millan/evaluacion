# Reflexión del mini-proyecto

## Qué aprendí

La verdad este proyecto me ayudó a entender cómo funciona una base de datos relacional de verdad. Antes no entendía muy bien para qué servían las claves foráneas pero ahora tiene sentido, básicamente son las que conectan las tablas entre sí y evitan que se guarden datos que no existen.

## Lo que más se me dificultó

El orden en que hay que crear las tablas. Al principio intenté crear la tabla prestamos primero y me daba error porque todavía no existían las tablas de usuarios y libros. Entonces tuve que entender que primero van las tablas que no dependen de nadie y de últimas la que tiene más relaciones.

## Decisiones que tomé

Separé los autores y las categorías en tablas propias porque si un autor tiene varios libros, no tiene sentido repetir su nombre en cada fila. Así si hay un error en el nombre solo se corrige en un solo lugar.

También le puse restricción al campo estado para que solo acepte ACTIVO, DEVUELTO o VENCIDO, porque si no alguien podría escribir cualquier cosa ahí y el sistema no tendría control.

## Qué le agregaría después

- Una tabla de multas para cuando alguien devuelve tarde
- Algo que actualice automáticamente el estado a VENCIDO cuando se pasa la fecha

## Conclusión

Fue útil porque se ve claramente cómo una base de datos bien diseñada resuelve los problemas que tenían con el Excel. Con las restricciones y las relaciones el sistema solo deja guardar datos válidos desde el principio.
