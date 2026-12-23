# Plan de pruebas, entorno de prueba y estimación

> ✏️ **Cómo leer este archivo:** junta tus apuntes de *Plan de pruebas*, *Entorno de prueba* y *Estimación*. Los dos últimos estaban incompletos (una sola definición cada uno), así que los completé con lo que necesitas para una entrevista. Lo agregado está marcado con ✏️.
>
> 📄 **El plan de pruebas completo que pediste** (los 9 puntos, definidos y aplicados a Sauce Demo) está en tu portafolio: `01-plan-de-pruebas/plan-de-pruebas.md`.

---

## 1. Plan de pruebas

* Es el documento que describe **el enfoque, los objetivos, el alcance, los recursos y el cronograma** de las pruebas de un proyecto.
* Asegura que el producto cumpla los requisitos y funcione bien antes de salir al mercado.

**Sus partes** (las 9 de tu nota):

| # | Parte | Pregunta que responde |
| --- | --- | --- |
| 1 | Introducción | ¿Qué se prueba y para qué? |
| 2 | Alcance | ¿Qué entra y qué no entra en las pruebas? |
| 3 | Enfoque | ¿Qué tipos de prueba y técnicas se usan? |
| 4 | Recursos | ¿Quién prueba y con qué herramientas? |
| 5 | Cronograma | ¿Cuándo se hace cada actividad? |
| 6 | Procesos de prueba | ¿Cuáles son los pasos, desde el análisis hasta el cierre? |
| 7 | Riesgos y problemas | ¿Qué puede salir mal y qué se hará si pasa? |
| 8 | Estrategia de comunicación | ¿Cómo y a quién se informan los avances y los bugs? |
| 9 | Criterios de aceptación | ¿Cuándo se considera que las pruebas terminaron bien? |

> ✏️ **Aclaración:** tus apuntes dicen que el plan se llena *"sí o sí"*. En empresas tradicionales es así. En equipos Scrum, a veces el plan es más corto (una página en Confluence o Jira), pero **las mismas preguntas siempre se responden**.

---

## 2. Entorno de prueba

* Es un sistema configurado para ejecutar pruebas: **una copia del entorno de producción** donde se simulan condiciones reales antes del lanzamiento.
* Sirve para encontrar errores antes de que lleguen al usuario.

> ✏️ **Agregado:** el resto de esta sección no estaba en tus apuntes.

**Los entornos más comunes** (de menos a más parecido al real):

| Entorno | Quién lo usa | Para qué |
| --- | --- | --- |
| Desarrollo (DEV) | Desarrolladores | Programar y hacer pruebas unitarias |
| Pruebas (QA o TEST) | **QA** | Ejecutar los casos de prueba: **aquí trabajarás tú** |
| Preproducción (STAGING o UAT) | QA y cliente | Prueba final, lo más parecido a producción |
| Producción (PROD) | Usuarios reales | El sistema en vivo |

**Qué tiene un entorno de prueba:**
* Servidor y sistema operativo
* Base de datos con **datos de prueba**, no reales
* Navegadores y dispositivos (Chrome, Edge, Android, iPhone…)
* Acceso a las herramientas: Jira, Postman, SQL Server

**Reglas de oro:**
* Antes de empezar, el QA hace un **smoke test** para confirmar que el entorno funciona.
* **Nunca se prueba en producción con datos reales** sin autorización.

---

## 3. Estimación de pruebas

* Es **calcular cuánto esfuerzo, tiempo y recursos** se necesitan para las pruebas.

> ✏️ **Agregado:** el resto de esta sección no estaba en tus apuntes.

**Por qué importa:** si el QA dice "necesito 2 días" y en realidad necesita 5, el proyecto se atrasa o se lanza sin probar bien.

**Cómo se estima** (técnicas comunes):

| Técnica | Cómo funciona |
| --- | --- |
| **Basada en experiencia** | Alguien con experiencia dice cuánto tomó algo parecido antes |
| **Dividir el trabajo (WBS)** | Separar en tareas pequeñas, estimar cada una y sumar |
| **Planning poker** | En Scrum, el equipo vota con cartas cuánto esfuerzo lleva cada historia |
| **Tres puntos** | Se estima un tiempo optimista (O), uno probable (P) y uno pesimista (Pe), y se calcula: **(O + 4×P + Pe) ÷ 6** |

**Ejemplo de tres puntos:** escribir 20 casos de prueba. Optimista 2 h, probable 4 h, pesimista 9 h.
(2 + 4×4 + 9) ÷ 6 = 27 ÷ 6 = **4.5 horas**.

> 💡 **Para ti:** este ejemplo es tu tarea de mañana. Anota cuánto tardas de verdad y compáralo con tu estimación. Eso también es aprender a estimar.
