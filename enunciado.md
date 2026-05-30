# Mini-proyecto biblioteca

## De qué se trata

Una institución tiene una biblioteca y necesita una base de datos para saber quién tiene qué libro prestado. Antes lo manejaban en Excel y eso generaba problemas como usuarios repetidos, no saber si un libro estaba disponible o no, y no tener control de las fechas de devolución.

## Qué tiene que guardar el sistema

- Los usuarios que pueden pedir libros
- Los libros que hay en la biblioteca
- Los autores de los libros
- Las categorías de los libros
- Los préstamos, con fecha de cuando se prestó, cuando se tiene que devolver y cuando se devolvió

## Tablas que se crearon

| Tabla | Para qué sirve |
|-------|----------------|
| usuarios | guarda los datos de las personas |
| libros | guarda los libros disponibles |
| autores | guarda los autores |
| categorias | guarda las categorías temáticas |
| prestamos | guarda cada préstamo que se hace |

## Reglas que tiene el sistema

- El correo de cada usuario tiene que ser único
- El ISBN de cada libro tiene que ser único
- Cada libro tiene que tener un autor y una categoría
- No se puede registrar un préstamo si el usuario o el libro no existen
- La fecha de devolución no puede ser antes de la fecha del préstamo
- El estado del préstamo solo puede ser ACTIVO, DEVUELTO o VENCIDO
