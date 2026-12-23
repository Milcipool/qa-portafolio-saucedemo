# Bugs y ciclo de vida de los bugs

> ✏️ **Cómo leer este archivo:** tus apuntes de error, defecto y fallo estaban **muy bien**. Los resumí. Pero el archivo se llamaba *"ciclo de vida de los bugs"* y **el ciclo de vida no estaba**. Lo agregué, porque **el miércoles lo usas en Jira** y es pregunta segura de entrevista.

---

## 1. ¿Qué es un bug?

* Un **defecto** en el software que provoca un comportamiento incorrecto o no deseado.
* El trabajo del QA es **encontrarlos antes que el cliente**.

## 2. Error, defecto y fallo (pregunta típica de entrevista)

| Término | Qué es | Ejemplo en una tienda en línea |
| --- | --- | --- |
| **Error** | Una equivocación **humana**: de código, de diseño o al interpretar los requisitos | El programador entiende mal el requisito del descuento |
| **Defecto (bug)** | El problema que queda **en el código** por ese error | El cálculo del descuento quedó mal programado |
| **Fallo** | Lo que **se ve** cuando se ejecuta el defecto: el sistema no hace lo esperado | El cliente paga más de lo que debía |

**En una línea:** la persona comete un **error** → el error deja un **defecto** en el código → el defecto produce un **fallo** que se ve.

---

## 3. Ciclo de vida de un bug

> ✏️ **Agregado:** no estaba en tus apuntes.

```
Nuevo → Asignado → En progreso → Corregido → En re-test → Cerrado
                                                  │
                                                  └─ si sigue fallando → Reabierto → Asignado…
```

| Estado | Qué significa | Quién lo mueve |
| --- | --- | --- |
| **Nuevo** | El QA acaba de reportarlo | QA |
| **Asignado** | El líder se lo da a un desarrollador | Líder o PO |
| **En progreso** | El desarrollador lo está arreglando | Desarrollador |
| **Corregido** | El desarrollador dice que ya está arreglado | Desarrollador |
| **En re-test** | El QA vuelve a probar el mismo caso | QA |
| **Cerrado** | El QA confirma que ya funciona | QA |
| **Reabierto** | El QA lo prueba y **sigue fallando** | QA |

**Otros estados posibles:**
* **Rechazado:** no es un bug. Por ejemplo, el sistema funciona como dice el requisito. Estos son los **"falsos bugs"** que menciona el video.
* **Duplicado:** otra persona ya lo había reportado.
* **Diferido:** sí es un bug, pero se arreglará en una versión futura porque no es urgente.

> 💡 **Para ti:** en Jira estos estados aparecen como columnas del tablero (To Do → In Progress → Done). Cada empresa adapta los nombres, pero la idea es la misma.

---

## 4. Severidad vs. prioridad

| | Severidad | Prioridad |
| --- | --- | --- |
| Qué mide | **Cuánto daño** hace el bug | **Qué tan pronto** hay que arreglarlo |
| Quién la decide | Normalmente el QA | Normalmente el Product Owner |

**Ejemplos:**
* **Severidad alta, prioridad alta:** no se puede pagar en la tienda.
* **Severidad baja, prioridad alta:** el logo de la empresa sale mal escrito en la página principal.
* **Severidad alta, prioridad baja:** se cae un reporte que solo se usa una vez al año.
* **Severidad baja, prioridad baja:** un error de ortografía en una página que casi nadie visita.

---

## 5. Qué lleva un buen reporte de bug

1. **Título claro:** qué falla, dónde y con qué dato
2. **Pasos para reproducirlo,** numerados
3. **Resultado esperado** vs. **resultado obtenido**
4. **Severidad y prioridad**
5. **Entorno:** navegador, sistema operativo, versión
6. **Evidencia:** captura o video

Tu plantilla `03-reportes-de-bugs/plantilla-bug.md` ya tiene todos estos campos.

---

## Notas tuyas (corregidas)

* Como QA debemos **detectar temprano** los defectos y **gestionarlos** para que no lleguen al usuario final.

> ✏️ **Corrección:** decía *"gestionar la concepción de estos errores"*. Lo que el QA gestiona es **el ciclo de vida de los defectos**. Los errores humanos no los controla el QA; lo que hace es encontrar los defectos que dejaron.
