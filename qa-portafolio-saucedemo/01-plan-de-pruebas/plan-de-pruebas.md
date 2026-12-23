# Plan de pruebas — Sauce Demo

| Campo | Valor |
| --- | --- |
| Proyecto | Pruebas funcionales de la tienda Sauce Demo y de la API Restful Booker |
| Versión del plan | 1.0 |
| Responsable | Milcíades Montes de Oca (QA) |
| Fecha | 21 de diciembre de 2026 |
| Estado | En ejecución |

> En cada sección, la línea en *cursiva* explica qué es esa parte del plan. Debajo está cómo se aplica a este proyecto.

---

## 1. Introducción

*Explica qué se va a probar, para qué y en qué contexto.*

Este plan describe las pruebas de **Sauce Demo** ([saucedemo.com](https://www.saucedemo.com)), una tienda en línea de demostración, y de la API de reservas **Restful Booker** ([restful-booker.herokuapp.com](https://restful-booker.herokuapp.com)).

**Objetivo:** verificar que el flujo de compra funcione correctamente, desde el inicio de sesión hasta la confirmación del pedido, en computadora y en celular, y encontrar y reportar los defectos antes de que lleguen al usuario.

---

## 2. Alcance

*Define qué entra y qué no entra en las pruebas, para que nadie dé por probado algo que no se probó.*

**Dentro del alcance:**

| Módulo | Qué se prueba |
| --- | --- |
| Login | Inicio y cierre de sesión, usuarios válidos, bloqueados y con errores |
| Catálogo | Listado, detalle de producto, ordenar por nombre y precio |
| Carrito | Agregar, quitar, contador del ícono, que se conserve al navegar |
| Checkout | Datos del cliente, validaciones, resumen, total con impuestos, confirmación |
| API | Crear, consultar, actualizar y borrar reservas; autenticación |
| Base de datos | Validación de datos con consultas SQL sobre una base de ejemplo |

**Fuera del alcance:**
* Pagos reales (la tienda es de demostración)
* Pruebas de rendimiento con carga de muchos usuarios
* Pruebas de seguridad avanzadas (penetración)
* Pruebas automatizadas (quedan para una fase posterior)

---

## 3. Enfoque

*Indica qué tipos de prueba y qué técnicas se usarán.*

| Aspecto | Decisión |
| --- | --- |
| Tipo de prueba | Funcionales, de compatibilidad (navegadores y celular) y de usabilidad básica |
| Nivel | Pruebas de sistema |
| Ejecución | Manual |
| Técnicas de diseño | Partición de equivalencia, valores límite, casos positivos y negativos |
| Exploratorias | 30 minutos por módulo para buscar defectos que los casos no cubren |
| Comparación de usuarios | Repetir los casos clave con `problem_user` y `error_user`, que tienen errores a propósito |
| Regresión | Volver a ejecutar los casos de alta prioridad después de cada re-test |

**Usuarios de prueba** (contraseña de todos: `secret_sauce`):

| Usuario | Para qué sirve |
| --- | --- |
| `standard_user` | Flujo normal |
| `locked_out_user` | Usuario bloqueado |
| `problem_user` | Tiene errores a propósito |
| `performance_glitch_user` | Responde lento |
| `error_user` | Falla en algunas acciones |
| `visual_user` | Tiene errores visuales |

---

## 4. Recursos

*Lista las personas, herramientas y entornos que se necesitan.*

**Personas:**

| Rol | Responsable | Tareas |
| --- | --- | --- |
| QA | Milcíades Montes de Oca | Planificar, diseñar y ejecutar pruebas; reportar bugs; informe final |

> En un equipo real se agregan el **Product Owner** (define prioridades y acepta el producto) y los **desarrolladores** (corrigen los bugs). En este proyecto de práctica, el QA cubre todo el proceso.

**Herramientas:**

| Herramienta | Uso |
| --- | --- |
| Hoja de cálculo | Casos de prueba |
| Jira | Registro y seguimiento de bugs |
| Postman | Pruebas de API |
| SQL Server (entorno en línea) | Consultas de validación |
| GitHub | Guardar y publicar el proyecto |

**Entornos:**

| Dispositivo | Sistema | Navegador |
| --- | --- | --- |
| Computadora | Ubuntu Linux | Google Chrome · Firefox |
| Celular simulado | Modo dispositivo de Chrome DevTools | Chrome |
| Celular real | ____ | ____ |

---

## 5. Cronograma

*Indica cuándo se hace cada actividad y qué se entrega.*

| Fecha | Actividad | Entregable |
| --- | --- | --- |
| 21 dic 2026 | Planificación | Este plan |
| 22 dic 2026 | Diseño y ejecución de casos de prueba | 20 casos en `casos-de-prueba.csv` |
| 23 dic 2026 | Reporte de bugs en Jira | Bugs en `03-reportes-de-bugs` |
| 24 dic 2026 | Pruebas de API | Colección de Postman |
| 26 dic 2026 | Validación con SQL | `consultas-validacion.sql` |
| 27 dic 2026 | Cierre | Informe final en el `README.md` |

---

## 6. Procesos de prueba

*Describe los pasos que se siguen, desde el análisis hasta el cierre.*

1. **Análisis:** recorrer la tienda e identificar qué se puede probar en cada módulo.
2. **Diseño:** escribir los casos de prueba con las técnicas del punto 3.
3. **Preparación:** comprobar que el sitio y las herramientas estén disponibles (smoke test).
4. **Ejecución:** ejecutar cada caso y anotar el resultado obtenido y el estado.
5. **Reporte de bugs:** cada caso fallido genera un bug en Jira con pasos, evidencia, severidad y prioridad.
6. **Re-test y regresión:** volver a probar lo corregido y los casos de alta prioridad.
7. **Cierre:** resumir los resultados en el informe final.

**Ciclo de vida de los bugs:** Nuevo → Asignado → En progreso → Corregido → En re-test → Cerrado (o Reabierto si sigue fallando).

---

## 7. Riesgos y problemas

*Anticipa lo que puede salir mal y qué se hará si pasa.*

| Riesgo | Probabilidad | Impacto | Qué se hará |
| --- | --- | --- | --- |
| El sitio de demostración no está disponible | Baja | Alto | Esperar y reprogramar la ejecución para el día siguiente |
| Poco tiempo para todos los módulos | Media | Medio | Ejecutar primero los casos de prioridad alta |
| Errores intencionales del sitio confundidos con fallas del entorno | Media | Bajo | Repetir con `standard_user` para comparar |
| Una API pública cambia o se reinicia | Media | Medio | Crear los datos de prueba al inicio de cada ejecución |

---

## 8. Estrategia de comunicación

*Define cómo y a quién se informa el avance y los problemas.*

| Qué se comunica | Medio | Cuándo |
| --- | --- | --- |
| Bugs encontrados | Jira | En cuanto se encuentran |
| Avance de la ejecución | Columna "Estado" de `casos-de-prueba.csv` | Al final de cada día |
| Bloqueos (sitio caído, herramienta que no funciona) | Nota en el informe | En cuanto ocurren |
| Resultados finales | Informe en el `README.md` | Al cierre |

> En un equipo Scrum, el avance también se comenta en la **reunión diaria (daily)**, y los bugs críticos se avisan de inmediato al Product Owner.

---

## 9. Criterios de aceptación

*Define cuándo se considera que las pruebas terminaron bien.*

**Criterios de entrada** (para empezar):
* El sitio y la API están disponibles.
* Los casos de prueba de alta prioridad están escritos.

**Criterios de salida** (para terminar):
* El 100% de los casos de **alta prioridad** se ejecutaron.
* Todos los casos fallidos tienen su bug reportado en Jira.
* No hay bugs de severidad **crítica** sin reportar.
* El informe final está escrito.

**Un caso se considera aprobado** cuando el resultado obtenido es igual al esperado.

> Los criterios de salida no exigen "cero bugs": por el principio 4, las pruebas no pueden demostrar que no quedan defectos. Lo que se exige es que los encontrados estén **reportados** y que el equipo sepa en qué estado está el producto.
