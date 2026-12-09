# Los 7 principios de las pruebas de software

> ✏️ **Cómo leer este archivo:** el texto es tuyo. Donde había algo que corregir, está marcado con ✏️ **Corrección**. Las partes 💡 son ejemplos de tu experiencia para usar en entrevistas.

## Trasfondo
* Ejemplo del video: un archivo que se mueve de A a B. Parece simple, pero tiene muchísimas combinaciones posibles (tamaños, tipos de archivo, permisos, conexión…).

## 1. No es posible hacer pruebas exhaustivas
* Necesitamos una cantidad óptima de pruebas, no probar todos los escenarios.
* Por eso se elige qué probar según el **riesgo**: primero lo más importante y lo que más puede fallar.

## 2. Agrupación de defectos
* Cerca del **80% de los defectos** suele estar en el **20% de los módulos** (regla de Pareto).
* Los bugs no se reparten parejo: se amontonan en pocas partes del sistema. Donde encuentras uno, busca más.

> ✏️ **Corrección:** antes decía *"Módulo de reporte 20% de los defectos"*. El número estaba al revés.
>
> 💡 **Ejemplo tuyo:** en Mayol, si los errores salían casi siempre en las mismas operaciones de SAP (por ejemplo, en las entradas de mercancía), eso es agrupación de defectos.

## 3. Paradoja del pesticida (las pruebas se desgastan)
* Si repites siempre las mismas pruebas, dejan de encontrar bugs nuevos, igual que los insectos se hacen resistentes a un pesticida.
* Hay que buscar continuamente mejoras para que las pruebas sigan siendo efectivas.
* Las pruebas repetitivas conviene automatizarlas.

## 4. Las pruebas muestran la presencia de defectos, no su ausencia
* Las pruebas están enfocadas a detectar defectos.
* **Pero no pueden demostrar que no queden defectos.** No encontrar bugs reduce el riesgo; no lo elimina.

> ✏️ **Corrección:** faltaba la segunda parte (*"no su ausencia"*). Es la parte que siempre preguntan.

## 5. La ausencia de errores es una falacia
* Un software puede estar libre de errores al 99% y aun así no servir, si no resuelve lo que el usuario necesita.
* Por eso no basta con **verificar** (¿lo construimos bien?). También hay que **validar** (¿construimos lo correcto?).

## 6. Pruebas tempranas
* Nos ahorran tiempo y dinero.
* Probar temprano también significa revisar los requisitos antes de programar. Un error encontrado en un documento cuesta mucho menos que uno encontrado en producción.

> 💡 **Ejemplo tuyo:** en Mayol, corregir una factura mal registrada antes de enviarla era rápido. Corregirla después de que llegaba al cliente costaba mucho más trabajo.

## 7. Las pruebas dependen del contexto
* No es lo mismo probar una app bancaria que una app de compras.
* La app bancaria necesita pruebas más estrictas de seguridad y de exactitud en los montos.

# NOTAS

* Estos principios son **ideas que guían las decisiones** del QA: cuánto probar (1), dónde buscar (2), cuándo renovar las pruebas (3), cómo comunicar los resultados (4 y 5), cuándo empezar (6) y cómo adaptarse a cada proyecto (7).

> ✏️ **Corrección:** antes decía que los principios eran *"un manual de seguimiento en cada prueba"*. No son pasos a seguir; son la **forma de pensar** que el QA usa para tomar decisiones.
