# Pruebas manuales y automáticas

> ✏️ **Cómo leer este archivo:** el texto es tuyo. Donde había algo que corregir, está marcado con ✏️ **Corrección**.

## Prueba manual
* El QA ejecuta las pruebas manualmente, sin herramientas de automatización.
* Cualquier aplicación debe probarse manualmente antes de **automatizar** sus pruebas.
* El 100% de automatización no es posible.

> ✏️ **Corrección:** decía *"antes de autorizarse"*. La idea del video es que primero se prueba a mano y **después** se decide qué automatizar.

## Objetivos de las pruebas manuales
* Encontrar la mayor cantidad posible de defectos antes de que lleguen al usuario
* Lograr una **buena cobertura** de los requisitos, priorizando según el riesgo
* Que los desarrolladores corrijan los bugs reportados

> ✏️ **Corrección importante:** decía *"garantizar que la aplicación esté libre de errores"* y *"cobertura del 100%"*. Las dos cosas **contradicen los principios** que ya estudiaste:
> - Principio 4: las pruebas no pueden demostrar que no hay errores.
> - Principio 1: probarlo todo es imposible.
>
> Si en una entrevista dices "100%", el entrevistador lo va a notar.

## Técnicas y niveles que se ven en las pruebas manuales

> ✏️ **Corrección:** el video los llama "tipos de pruebas manuales", pero mezcla dos cosas distintas. Están separadas aquí.

**Técnicas** (cuánto sabes del código):
* **Caja negra:** pruebas sin conocer el funcionamiento interno. Se prueban las entradas y se observan las salidas. **Es lo que más hace un QA funcional.**
* **Caja blanca:** las pruebas se centran en el código fuente. Normalmente las hacen los desarrolladores.

**Niveles** (qué tamaño del sistema pruebas):
* **Unitarias:** componentes o módulos individuales. Casi siempre las escriben los desarrolladores, y son automatizadas.
* **Integración:** cómo interactúan los componentes entre sí.
* **Sistema:** el software completo.
* **Aceptación:** validan si el software cumple los requisitos del cliente y está listo para lanzarse.

## ¿Cómo realizar pruebas manuales?
1. Leer y comprender la documentación (requisitos, guías)
2. Escribir casos de prueba que cubran los requisitos
3. Ejecutar los casos de prueba
4. Reportar los errores
5. Cuando se corrijan los errores, volver a ejecutar los casos que fallaron (re-test)

## Pruebas manuales vs. automáticas

| Manuales | Automáticas |
| --- | --- |
| Requieren intervención humana | Usan herramientas |
| Necesitan mano de obra calificada | Ahorran tiempo y mano de obra |
| Se puede probar cualquier tipo de software | Convienen para funciones **estables**, que no cambian seguido |
| Son repetitivas y aburridas | Reducen la parte repetitiva |

> ✏️ **Corrección:** decía *"solo para sistemas estables no changes"*. Se puede automatizar en sistemas que cambian, pero cada cambio obliga a reparar los scripts. Por eso conviene empezar por lo **estable**.

## Herramientas de automatización (por para qué sirven)

| Herramienta | Para qué sirve |
| --- | --- |
| Selenium, Cypress, Playwright | Pruebas de interfaz web (lo que ve el usuario en el navegador) |
| Appium | Pruebas de apps móviles (Android e iOS) |
| JUnit | Pruebas unitarias en Java |
| Cucumber | Escribir pruebas en lenguaje casi natural (BDD) |
| JMeter, LoadRunner | Pruebas de **rendimiento** y carga |

> ✏️ **Corrección:** estaban todas juntas. JMeter y LoadRunner no prueban funciones, sino **rendimiento** (cuántos usuarios aguanta el sistema). Agregué **Playwright**, la herramienta moderna que te recomendé para la fase 2, porque usa JavaScript.

## Pruebas automáticas

### 1. Introducción
Son un componente clave del ciclo de desarrollo: ayudan a asegurar la calidad, hacen el proceso de prueba más eficiente y permiten entregar el producto más rápido y con más seguridad.

### 2. ¿Qué son?
Usan herramientas y scripts (código) para ejecutar casos de prueba de forma repetida sin que una persona haga los pasos. Esto facilita detectar errores temprano, mejora la eficiencia y libera a los testers para tareas más complejas.

### 3. Beneficios
* **Rapidez y ahorro:** reducen el tiempo y los costos asociados a las pruebas manuales.
* **Mayor cobertura:** se pueden ejecutar más casos de prueba en distintas configuraciones.
* **Detección temprana:** los errores se encuentran y corrigen en etapas iniciales, lo que evita correcciones costosas después.

> ✏️ **Corrección:** decía *"cobertura exhaustiva"*. Es **mayor** cobertura, no exhaustiva (principio 1).

## Proceso de automatización
1. **Identificar qué casos automatizar.** No todos son candidatos: los de partes que cambian mucho no conviene automatizarlos.
2. **Seleccionar la herramienta**
3. **Escribir los scripts**
4. **Ejecutar y reportar**
5. **Mantenimiento continuo** de los scripts cuando el software cambia

# NOTAS

* Pendiente: buscar en Google *"mejores sitios para practicar testing Abstracta"* (sitios de práctica para distintos tipos de pruebas).
* En muchos proyectos no se pueden automatizar las pruebas, sobre todo si lo que se va a probar cambia continuamente. También dependen del cronograma y los objetivos. Casi siempre, combinar los dos enfoques da la cobertura más efectiva: se pueden hacer pruebas manuales y, al mismo tiempo, escribir código de automatización.
