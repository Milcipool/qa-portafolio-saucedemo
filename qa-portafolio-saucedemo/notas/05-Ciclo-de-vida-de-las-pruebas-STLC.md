# Ciclo de vida de las pruebas de software (STLC)

> ✏️ **Cómo leer este archivo:** el texto es tuyo. Donde había algo que corregir o completar, está marcado con ✏️ **Corrección**. Las partes 💡 son ejemplos para entrevistas.

## ¿Qué es el STLC?
1. Es una secuencia de actividades que se realizan durante el proceso de pruebas para asegurar la calidad.
2. Abarca actividades de **verificación** y de **validación**. No es una prueba aislada, sino una serie de pasos sistemáticos.

## Fases del STLC
1. Análisis de requisitos
2. Planificación de pruebas
3. Desarrollo de casos de prueba
4. Configuración del entorno de prueba
5. Ejecución de pruebas
6. Cierre del ciclo de pruebas

> ✏️ **Nota ISTQB 4.0:** el ISTQB actual las llama **actividades** y no fases rígidas, porque se pueden repetir o hacer al mismo tiempo (sobre todo en Agile). Su lista es: planificación, monitoreo y control, análisis, diseño, implementación, ejecución y cierre. Las 6 del video siguen sirviendo para entender el proceso y para la entrevista.

## 1. Análisis de requisitos
* Se analizan los requisitos del software para comprender sus funcionalidades y características clave.
* Se **identifican** los escenarios de prueba (qué se puede probar) y se aclaran las dudas con el analista o el Product Owner.
* Se establecen las bases para el proceso de prueba.

> ✏️ **Corrección:** decía *"se modifican los escenarios"*. En esta fase los escenarios se **identifican**; todavía no existen para modificarlos.
>
> 💡 **Ejemplo:** si el requisito dice "el usuario puede pagar con tarjeta", el QA pregunta: ¿qué tarjetas se aceptan? ¿Qué pasa si la tarjeta está vencida?

## 2. Planificación de pruebas
* Se crea el **plan de pruebas** (test plan), que define:
    - **Alcance:** qué se prueba y qué no
    - **Enfoque:** tipos de prueba, manual o automatizada
    - **Recursos:** personas, herramientas, entornos
    - **Cronograma:** fechas y tiempos
    - **Riesgos:** qué podría salir mal
    - **Criterios de entrada y salida:** cuándo se empieza y cuándo se termina

> ✏️ **Corrección:** estaba incompleta (solo decía "alcance"). Esta lista es lo que lleva un test plan. Tu portafolio ya tiene uno en `01-plan-de-pruebas`: ábrelo y compara.

## 3. Desarrollo de casos de prueba
* Se definen los pasos, los datos de entrada y el **resultado esperado**.
* **HLTC (High Level Test Cases)**: casos de alto nivel, una línea que dice qué se verifica. Ejemplo: "Verificar que el buscador muestre los resultados relacionados".
* **Test cases detallados:** cada HLTC se desarrolla con precondición, pasos, datos y resultado esperado.

> ✏️ **Corrección:** decía *"Higth Level Text Cases"*. Es **High Level Test Cases**. Y no "se espera la salida esperada", sino que **se define el resultado esperado**.

## 4. Configuración del entorno de prueba
* Configuración de servidores
* Creación de bases de datos y datos de prueba
* Instalación del software necesario

> 💡 **Para ti:** muchas veces este trabajo lo hacen los desarrolladores o el equipo de infraestructura. El QA comprueba que el entorno esté listo, normalmente con un **smoke test** rápido.

## 5. Ejecución de pruebas
* Ejecutar los casos de prueba y marcar cada uno como aprobado o fallido
* Reportar los bugs encontrados
* Volver a probar los bugs corregidos (re-test) y hacer regresión
* Generar informes de avance

> ✏️ **Corrección:** se agregaron reportar bugs, re-test y regresión, que también son parte de la ejecución.

## 6. Cierre del ciclo de pruebas
* Evaluar los resultados: cuántos casos pasaron, cuántos fallaron, bugs abiertos
* Preparar el **informe de cierre** y anotar las lecciones aprendidas
* Con esa información, el equipo decide: ¿está listo para lanzarse?

> ✏️ **Corrección:** el QA **da la información** para decidir, pero la decisión de lanzar normalmente la toma el Product Owner o el gerente del proyecto.
