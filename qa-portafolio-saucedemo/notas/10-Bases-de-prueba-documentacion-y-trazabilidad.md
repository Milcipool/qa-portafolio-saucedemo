# Bases de prueba, documentación y matriz de trazabilidad

> ✏️ **Cómo leer este archivo:** junta tus apuntes de *Bases de pruebas*, *Documentación de pruebas* y *Matriz de trazabilidad*, porque los tres hablan de los documentos del QA. Las ideas son tuyas, resumidas. Las correcciones están marcadas con ✏️.

---

## 1. Bases de prueba (test basis)

* Es **toda la información que el QA usa para saber qué probar y cuál es el resultado esperado**.
* Sirve para definir el alcance de las pruebas y escribir casos de prueba efectivos.

> ✏️ **Corrección:** tus apuntes decían *"el análisis de pruebas, también conocido como bases de pruebas"*. Son dos cosas distintas:
> - **Base de prueba:** los **documentos** (requisitos, diseños, maquetas…).
> - **Análisis de pruebas:** la **actividad** de leer esos documentos para decidir qué probar.

**Documentos que pueden ser base de prueba:**

| Documento | Qué contiene |
| --- | --- |
| Requisitos del usuario (ERU) | Lo que el cliente necesita y espera |
| Requisitos del sistema (ERS) | Los requisitos técnicos y funciones del sistema |
| Diseño del sistema | La arquitectura: cómo está construido |
| Casos de uso | Cómo interactúa el usuario con el sistema en situaciones concretas |
| Diagramas de flujo | El recorrido de los datos entre componentes |
| Prototipos y maquetas | La parte visual: colores, botones, menús |
| Manuales de usuario | Cómo se usa el software |
| **Historias de usuario y criterios de aceptación** | En Scrum: "Como cliente quiero pagar con tarjeta para…" y las condiciones que deben cumplirse |

> ✏️ **Agregado:** las **historias de usuario con criterios de aceptación** no estaban en tus apuntes, y en empresas que usan Scrum (como pide la vacante) **son la base de prueba principal**. En Jira las vas a ver todo el tiempo.

> ✏️ **Corrección:** decía *"cubran todos los escenarios posibles"* y *"probadas exhaustivamente"*. Recuerda el **principio 1**: probarlo todo es imposible. Lo correcto es *cubrir los escenarios más importantes según el riesgo*.

---

## 2. Documentación de pruebas

* A diferencia de los desarrolladores, **el QA escribe mucho**. La documentación deja claro qué se probó, cómo y con qué resultado.

| Documento | Para qué sirve |
| --- | --- |
| **Estrategia de pruebas** | Las reglas generales de pruebas de la empresa o del producto: qué niveles y tipos se hacen siempre |
| **Plan de pruebas** | Para **un proyecto concreto**: alcance, enfoque, recursos, cronograma, riesgos |
| **Casos de prueba** | Las instrucciones paso a paso para probar una función |
| **Registro de defectos** | Todos los bugs encontrados: dónde, qué pasó y qué debía pasar |
| **Informe de pruebas** | Los resultados: cuántos casos pasaron, cuántos fallaron, bugs y su gravedad |
| **Matriz de trazabilidad** | Qué casos de prueba cubren cada requisito |

> ✏️ **Corrección:** tus apuntes decían que en los informes *"se usan aplicaciones para escribir esos casos de prueba como TestRail"*. **TestRail y Zephyr** son herramientas de **gestión de pruebas**: ahí se escriben los casos, se ejecutan y salen los informes. **Zephyr está en la vacante de Oriontek**: funciona dentro de Jira.

> ✏️ **Aclaración:** la **estrategia** es general (para toda la empresa o el producto) y el **plan** es específico (para un proyecto o una versión).

---

## 3. Matriz de trazabilidad de requisitos (RTM)

* Es una tabla que **conecta cada requisito con los casos de prueba que lo verifican**.
* Sirve para comprobar que **ningún requisito se quedó sin probar** y, si un caso falla, saber qué requisito está afectado.
* Es una plantilla: cada equipo le pone o le quita columnas.

**Ejemplo con Sauce Demo:**

| ID | Requisito | Origen | Casos de prueba | Estado |
| --- | --- | --- | --- | --- |
| R1 | El usuario puede iniciar sesión | Historia de usuario HU-01 | CP-001, CP-002, CP-003 | En prueba |
| R2 | El usuario puede ordenar productos por precio | HU-04 | CP-010, CP-011 | Pendiente |
| R3 | El total del pedido incluye impuestos | HU-09 | CP-020 | Pendiente |

> 💡 **Para ti:** tus apuntes decían que la matriz *"no es tan común"*. Depende del sector. En **bancos y empresas financieras** se usa mucho, porque deben demostrar que todo requisito se probó. Zephyr la genera automáticamente al enlazar casos con historias en Jira.
