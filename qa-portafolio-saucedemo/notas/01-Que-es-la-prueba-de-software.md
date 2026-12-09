# ¿Qué es la prueba de software?

> ✏️ **Cómo leer este archivo:** el texto es tuyo. Donde había algo que corregir, está marcado con ✏️ **Corrección** y una explicación.

## 1. La prueba de software, ¿qué es?
* Verificar si cumple con los requisitos esperados
* Pruebas manuales y pruebas automáticas
* Encontrar defectos (bugs) y reducir el riesgo de que lleguen al usuario

> ✏️ **Corrección:** antes decía *"que el software esté sin bugs"*. Probar **no** garantiza que no queden errores (principio 4). Lo que hace es **encontrarlos y reducir el riesgo**. En una entrevista, esta diferencia es clave.

## 2. ¿Por qué es importante la prueba de software?
* Para identificar temprano los errores
* Confiabilidad
* Satisfacción del cliente

## 3. ¿Cuál es la necesidad de las pruebas?
* Pérdidas económicas
* Pérdidas humanas
* Desprestigio de la empresa

## 4. ¿Cuáles son los beneficios de las pruebas de software?
* Rentable: ahorramos dinero
* Seguridad
* Mejor calidad del software
* Satisfacción del cliente

> ✏️ **Corrección:** antes decía *"Calidad del software 100% al mínimo"*. Ninguna prueba logra un 100%. El beneficio es **mejorar la calidad**.

## 5. Niveles y tipos de prueba

> ✏️ **Corrección:** antes estaban todas juntas dentro de "pruebas funcionales". En el ISTQB actual son **grupos distintos**: los niveles dicen *qué tamaño* del sistema pruebas, y los tipos dicen *qué característica* pruebas.

**Niveles** (de lo más pequeño a lo más grande):
* Pruebas unitarias: una pieza del código
* Pruebas de integración: cómo se comunican las piezas
* Pruebas de sistema: el sistema completo
* Pruebas de aceptación: el usuario confirma que es lo que pidió

**Tipos:**
* Pruebas funcionales: ¿el software hace lo que debe?
* Pruebas no funcionales: ¿qué tan bien lo hace?
    - Rendimiento
    - Seguridad
    - Usabilidad

**Pruebas relacionadas con cambios** (en el video aparecen como "de mantenimiento"):
* Re-test o prueba de confirmación: comprobar que un bug corregido ya no falla
* Regresión: comprobar que el cambio no rompió lo que ya funcionaba

| Grupo | Pregunta que responde | Ejemplos |
| --- | --- | --- |
| Niveles | ¿Qué tamaño del sistema pruebo? | Unitaria, integración, sistema, aceptación |
| Tipos | ¿Qué característica pruebo? | Funcional, no funcional |
| Cambios | ¿Algo cambió? | Re-test, regresión |

Una prueba de sistema puede ser funcional o no funcional. Por eso no se meten unos grupos dentro de otros.

# NOTAS

1. Las pruebas de software verifican que el sistema y sus datos cumplan con los requisitos y criterios esperados, por medio de pruebas manuales minuciosas y pruebas automáticas con ayuda de programas. Así, cuando el software se pone en producción, se reduce al mínimo la cantidad de bugs o errores.

   > ✏️ **Corrección:** antes decía *"funcione sin bugs o errores"*. Cambiado a **"se reduce al mínimo"**, por el mismo motivo del punto 1.

2. La importancia de las pruebas de software es identificar los errores temprano, para no perder tiempo en producción, y dar confiabilidad y satisfacción al cliente a la hora de entregar el software.

3. La necesidad de las pruebas es evitar pérdidas económicas. Un software que no se probó como es debido puede causar errores: por ejemplo, una transacción bancaria podría desviarse a otra cuenta o perderse. También puede haber pérdidas de vidas humanas: el software de aeropuertos, hospitales y otros servicios públicos puede afectar la vida de quienes reciben el servicio. Y la empresa que maneja el software podría sufrir desprestigio y demandas, como en el ejemplo del banco. Por eso las pruebas son imprescindibles.

4. Los beneficios de las pruebas son la rentabilidad y el ahorro de dinero: un software que funciona deja ganancias a las compañías que lo usan y evita estar en mantenimiento continuo por falta de revisión. También da seguridad, tanto al cliente como al empresario que usa el software probado, y de ahí viene la satisfacción y la confianza del cliente.

5. Los niveles y tipos de prueba organizan el trabajo del QA: los niveles van de lo más pequeño (una pieza del código) a lo más grande (el sistema completo con el usuario), y los tipos cubren tanto lo que el software hace (funcional) como qué tan bien lo hace (seguridad, rendimiento, usabilidad).

   > ✏️ **Corrección:** reescrita para separar niveles y tipos, como en el punto 5.
