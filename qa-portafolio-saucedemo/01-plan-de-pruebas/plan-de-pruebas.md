# Plan de pruebas — Sauce Demo

**Versión:** 1.0 · **Autor:** Milcíades Montes de Oca · **Fecha:** ____

## 1. Objetivo

Verificar que el flujo de compra de Sauce Demo funciona correctamente, desde el inicio de sesión hasta la confirmación del pedido, en web y en celular.

## 2. Alcance

**Se prueba:**
- Inicio y cierre de sesión
- Catálogo de productos: listado, detalle y ordenamiento
- Carrito: agregar, quitar y ver productos
- Checkout: datos del cliente, resumen, total y confirmación

**No se prueba:**
- Pagos reales (la tienda es de demostración)
- Rendimiento y seguridad avanzada

## 3. Usuarios de prueba

La contraseña de todos es `secret_sauce`.

| Usuario | Para qué sirve |
| --- | --- |
| `standard_user` | Flujo normal |
| `locked_out_user` | Usuario bloqueado |
| `problem_user` | Tiene errores a propósito |
| `performance_glitch_user` | Responde lento |
| `error_user` | Falla en algunas acciones |
| `visual_user` | Tiene errores visuales |

## 4. Enfoque

- Pruebas funcionales manuales, con casos diseñados por partición de equivalencia y valores límite.
- Casos positivos (lo que debe funcionar) y negativos (lo que debe dar error controlado).
- Comparar el comportamiento de `standard_user` contra los demás usuarios para encontrar defectos.
- Pruebas exploratorias de 30 minutos por módulo.

## 5. Entornos

| Dispositivo | Navegador | Versión |
| --- | --- | --- |
| Computadora | Google Chrome | ____ |
| Celular (modo dispositivo de Chrome) | Chrome | ____ |
| Celular real | ____ | ____ |

## 6. Criterios

- **Inicio:** el sitio está disponible y los casos están escritos.
- **Aprobado:** un caso pasa si el resultado obtenido es igual al esperado.
- **Fin:** todos los casos ejecutados y todos los fallos reportados como bug.

## 7. Entregables

Casos de prueba, reportes de bugs, colección de Postman, consultas SQL y resumen final en el README.

## 8. Riesgos

- El sitio demo podría cambiar o no estar disponible.
- Algunos errores son intencionales del sitio: igual se reportan como si fuera un producto real.
