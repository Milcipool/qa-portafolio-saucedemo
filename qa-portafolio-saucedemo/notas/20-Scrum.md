# Scrum

> ✏️ **Cómo leer este archivo:** tus apuntes estaban bien organizados. Corregí un error sobre la Daily y completé lo que faltaba (los artefactos y las partes vacías). **Scrum está en la vacante**: esta es una de las páginas más importantes para la entrevista.

---

## 1. ¿Qué es Scrum?

* Es un **marco de trabajo ágil**: un conjunto de roles, eventos y reglas para organizar el trabajo en ciclos cortos.

## 2. Roles

| Rol | Qué hace |
| --- | --- |
| **Product Owner (PO)** | Representa al cliente. Decide **qué** se hace y en qué orden (prioridades) |
| **Scrum Master** | Facilita: ayuda al equipo a seguir Scrum y quita obstáculos. **No es un jefe** |
| **Equipo de desarrollo** (*Developers*) | Construye el producto. **Incluye a los QA** |

> 💡 **Para ti:** en Scrum, el QA es parte del equipo de desarrollo, al mismo nivel que los programadores.

## 3. El Sprint

* Un periodo **fijo de 1 semana a 1 mes** (lo más común: **2 semanas**) en el que se entrega software funcional y probado.

**Ejemplo (tuyo):**
* Sprint 1 (2 semanas): módulo de suma, 30 tareas
* Sprint 2 (2 semanas): módulo de resta, 20 tareas

## 4. Eventos

| Evento | Cuándo | Para qué | Duración |
| --- | --- | --- | --- |
| **Sprint Planning** | Al inicio del sprint | Elegir qué tareas se harán y cómo | Hasta 8 h (sprint de un mes) |
| **Daily Scrum** | Todos los días | Cada miembro cuenta qué hizo, qué hará y si tiene bloqueos | **15 minutos** |
| **Sprint Review** | Al final del sprint | Mostrar lo terminado al PO y a los interesados y recibir retroalimentación | Hasta 4 h |
| **Sprint Retrospective** | Después de la Review | El equipo analiza **cómo trabajó** y qué mejorar en el próximo sprint | Hasta 3 h |

> ✏️ **Corrección:** tus apuntes decían que el QA participa en la Daily *"solo en el equipo de QA"*. **La Daily es de todo el equipo de desarrollo, programadores y QA juntos.** Ahí el QA avisa, por ejemplo, "encontré un bug crítico en el pago" o "estoy bloqueado porque el entorno de pruebas no funciona".

> ✏️ **Agregado:** la **Retrospective** no tenía descripción. Su objetivo es **mejorar la forma de trabajar** del equipo, no revisar el producto.

## 5. Artefactos

> ✏️ **Agregado:** no estaban en tus apuntes.

| Artefacto | Qué es |
| --- | --- |
| **Product Backlog** | Lista ordenada de todo lo que se quiere hacer en el producto (historias de usuario). La ordena el PO |
| **Sprint Backlog** | Las tareas elegidas para el sprint actual |
| **Incremento** | Lo terminado en el sprint: software que funciona |

**Dos conceptos que se preguntan mucho:**
* **Historia de usuario:** un requisito escrito desde el punto de vista del usuario. Ejemplo: *"Como cliente, quiero filtrar productos por precio, para encontrar lo que puedo pagar"*. Tiene **criterios de aceptación**, que son la base para tus casos de prueba.
* **Definición de Terminado** (*Definition of Done*): lo que debe cumplirse para decir que algo está terminado. Casi siempre incluye **"probado por QA y sin bugs críticos abiertos"**.

## 6. Cómo trabaja el QA en Scrum

1. **Sprint Planning:** revisa las historias, aclara los criterios de aceptación y estima el esfuerzo de prueba.
2. **Daily:** informa su avance, los bugs importantes y los bloqueos.
3. **Durante el sprint:** escribe casos y prueba **en cuanto** cada historia está lista, no al final.
4. **Colaboración continua:** habla seguido con los desarrolladores y el PO para resolver dudas rápido.
5. **Automatización:** la regresión automatizada ayuda a no quedarse sin tiempo al final del sprint.
6. **Sprint Review:** puede mostrar la calidad de lo entregado (casos ejecutados, bugs).
7. **Retrospective:** propone mejoras. Ejemplo: "las historias llegan sin criterios de aceptación claros".

## 7. Tu Scrum en 2 minutos (para la entrevista)

> "Scrum es un marco ágil donde el trabajo se divide en sprints, normalmente de dos semanas. Hay tres roles: el Product Owner, que prioriza; el Scrum Master, que facilita; y el equipo de desarrollo, donde estamos los QA. Cada sprint empieza con la Planning, todos los días hay una Daily de 15 minutos, y al final se hacen la Review, para mostrar lo terminado, y la Retrospective, para mejorar cómo trabajamos. Como QA, participo desde la Planning aclarando los criterios de aceptación y pruebo cada historia en cuanto está lista, no al final del sprint."
