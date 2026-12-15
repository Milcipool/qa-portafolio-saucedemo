# Diferencias entre pruebas manuales y automáticas

> ✏️ **Cómo leer este archivo:** tu texto original era casi una transcripción del video. Lo organicé en puntos cortos **conservando todas tus ideas**, para que sea más fácil de estudiar. Las correcciones están marcadas con ✏️.

Las pruebas manuales y las automáticas son dos enfoques distintos para probar software, cada uno con ventajas y desventajas. **La diferencia principal está en quién las ejecuta**: una persona o una herramienta.

## Pruebas manuales: las ejecuta una persona
* **Cómo funcionan:** el tester toma el caso de prueba (un documento que dice cómo hacer la prueba), sigue los pasos y evalúa cómo se comporta el software.
* **Permiten explorar:** el tester puede descubrir problemas inesperados, porque se adapta y usa el software como lo haría un usuario real.
* **Evalúan la experiencia del usuario:** además de ver si todo funciona, el QA da la perspectiva del usuario final (¿es cómodo? ¿se entiende?).
* **Son más lentas y costosas,** sobre todo cuando hay que repetir pruebas muchas veces, en distintas configuraciones y plataformas.
* **Pueden ser subjetivas:** la interpretación del tester puede influir en el resultado.

> ✏️ **Corrección:** decía *"las pruebas manuales son exploratorias"*. Mejor: **permiten** hacer pruebas exploratorias. Muchas pruebas manuales siguen un guion fijo (el caso de prueba) y no son exploratorias.

## Pruebas automáticas: las ejecutan herramientas
* **Cómo funcionan:** usan herramientas y scripts (código) para ejecutar los casos de prueba sin que una persona haga los pasos.
* **Son rápidas y repetibles:** ideales para tareas repetitivas y para probar en varias configuraciones. Ejemplo del video: comprobar que la web funcione igual en Firefox, Chrome y Edge.
* **Son objetivas:** los resultados son consistentes porque siguen lógica y condiciones predefinidas, sin depender de la interpretación de nadie.
* **Son rentables a largo plazo:** automatizar al principio es lento y costoso, pero después se puede probar todo en horas, sobre todo en productos grandes.

> ✏️ **Corrección:** *"sin intervención humana"* aplica solo a la ejecución. Una persona tiene que **escribir los scripts, mantenerlos cuando el software cambia y analizar los resultados**.

## Resumen

| | Manuales | Automáticas |
| --- | --- | --- |
| Quién ejecuta | Una persona | Una herramienta o script |
| Velocidad | Lentas | Rápidas |
| Costo | Bajo al inicio, alto si se repiten mucho | Alto al inicio, bajo a largo plazo |
| Ideales para | Exploratorias, experiencia de usuario, funciones nuevas o que cambian | Regresión, tareas repetitivas, varios navegadores |
| Resultado | Puede ser subjetivo | Objetivo y consistente |

## ¿Cuál elegir?
* Depende del contexto del proyecto: en algunos no se puede automatizar.
* Depende del presupuesto: si hay un solo QA, casi siempre se enfocará en las manuales y no tendrá tiempo de automatizar. Automatizar requiere más personas o capacitación en programación.
* **Lo ideal es combinar los dos:** hacer pruebas manuales y, al mismo tiempo, ir automatizando las que se repiten.
