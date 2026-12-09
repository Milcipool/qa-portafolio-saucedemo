# El modelo V de las pruebas de software

> ✏️ **Cómo leer este archivo:** el texto es tuyo. Donde había algo que corregir, está marcado con ✏️ **Corrección**.

## Términos que se deben conocer
* **SDLC** (Software Development Life Cycle): ciclo de vida del desarrollo de software
* **STLC** (Software Testing Life Cycle): ciclo de vida de las pruebas de software

## ¿Qué es el modelo V?

Es un modelo en el que **cada etapa de desarrollo (lado izquierdo) tiene su nivel de prueba (lado derecho)**, y esa prueba se planifica desde que se hace la etapa de la izquierda.

**Versión simplificada (la del video):**

```
Análisis  ───────────────────────────  Pruebas
   Diseño  ──────────────────────  Pruebas
      Implementación  ──────────  Pruebas
                Codificación
```

**Versión ISTQB (la que suelen preguntar en entrevistas):**

```
Requisitos del usuario  ─────────────────────  Pruebas de aceptación
   Diseño del sistema  ─────────────────  Pruebas de sistema
      Diseño de arquitectura  ─────────  Pruebas de integración
         Diseño de módulos  ───────  Pruebas unitarias
                      Codificación
```

> ✏️ **Corrección:** en tus apuntes, la punta de abajo decía *"Verificación"* y debajo estaba *"Mantenimiento"*. En la punta de la V va la **codificación** (programar), y el mantenimiento no forma parte de la V. Las dos versiones dicen lo mismo; la del ISTQB solo pone nombre a cada par.

**Cómo leerla:** lo de arriba a la izquierda se empareja con lo de arriba a la derecha. Por ejemplo, los requisitos del usuario se comprueban con las pruebas de aceptación.

## Problemas del modelo en cascada
* Poco margen para hacer ajustes durante el proyecto cuando cambian las exigencias
* El usuario final no participa hasta que termina la programación
* A veces los fallos solo se detectan al final del desarrollo

## Solución al modelo en cascada
* El modelo V: planifica las pruebas de cada nivel **desde el inicio**, en vez de dejarlas para el final

> ✏️ **Corrección:** el modelo V mejora la cascada, pero **sigue siendo secuencial**: una etapa detrás de otra. Por eso todavía comparte algunos de sus problemas. La solución que más se usa hoy es **Agile/Scrum**: se trabaja en ciclos cortos (sprints), el usuario ve avances seguido y se prueba durante todo el proceso. Lo verás en los días 16 y 17.

## Conclusión
* La prueba no es una actividad independiente: tiene que adaptarse al modelo de desarrollo del proyecto (cascada, V o Agile).
* En cualquier modelo, las pruebas deben hacerse en todos los niveles, desde los requisitos hasta la entrega.
