# Casos de prueba

Abre `casos-de-prueba.csv` en Excel o Google Sheets. Los tres primeros casos son ejemplos: escribe el resto con el mismo formato hasta llegar a 20–30.

## Cómo llenar cada columna

| Columna | Qué poner |
| --- | --- |
| ID | CP-001, CP-002… en orden |
| Módulo | Login, Catálogo, Carrito o Checkout |
| Título | Qué se prueba, en una línea |
| Precondición | Qué debe pasar antes de empezar |
| Pasos | Numerados y concretos |
| Datos de prueba | Usuario, contraseña, textos o números usados |
| Resultado esperado | Lo que debería pasar según la lógica del sistema |
| Resultado obtenido | Lo que pasó de verdad (se llena al ejecutar) |
| Estado | Pendiente, Aprobado o Fallido |
| Prioridad | Alta, Media o Baja |
| Bug relacionado | Si falló, el ID del bug (BUG-001) |

## Ideas para no quedarte corto

- **Login:** contraseña incorrecta, ambos campos vacíos, mayúsculas, espacios, cada usuario de prueba.
- **Catálogo:** ordenar por nombre y precio en ambos sentidos, abrir el detalle, que las imágenes correspondan.
- **Carrito:** agregar uno y varios, quitar, que el número del ícono cambie, que se conserve al navegar.
- **Checkout:** campos vacíos, código postal con letras, que el total sume bien, cancelar, terminar la compra.
- Repite los casos clave con `problem_user` y `error_user`: ahí están los bugs.
