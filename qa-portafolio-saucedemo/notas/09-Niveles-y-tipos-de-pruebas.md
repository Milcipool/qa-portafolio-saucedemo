# Niveles y tipos de pruebas

> ✏️ **Cómo leer este archivo:** tu texto original era casi una transcripción del video (más de 5,000 palabras). Lo organicé en puntos cortos **conservando todas tus ideas y los ejemplos del video**, para que lo puedas repasar en 15 minutos. Las correcciones están marcadas con ✏️.

---

## 1. Pruebas unitarias

* Validan **cada componente o función por separado**, para comprobar que funciona como se espera de forma aislada.
* El objetivo es detectar y corregir errores **temprano**.
* **Las hacen los desarrolladores:** cuando programan una clase o una función, escriben pruebas para ella. El QA normalmente no las hace, pero debe saber qué son.

> ✏️ **Corrección:** tus notas decían primero que las hacen *"tanto los QA como los desarrolladores"* y después que *"los QA no hacen pruebas unitarias"*. Lo correcto es lo segundo: **las hacen los desarrolladores**.

**Ejemplo del video (calculadora):** un método `suma` recibe dos números. ¿Qué pasa si le envío `-10` y la letra `"a"`? ¿Cómo se comporta? Eso es una prueba unitaria de una función.

**Tipos:**
* De funciones y métodos: que den el resultado correcto con distintas entradas
* De lógica de negocio: que se cumplan las reglas propias de la aplicación

> ✏️ **Corrección:** el video dice que las pruebas de integración *"a menudo se consideran unitarias"*. En el ISTQB son **niveles distintos**. No lo digas así en una entrevista.

**Herramientas por lenguaje:**

| Lenguaje | Herramienta |
| --- | --- |
| Java | JUnit |
| Python | pytest |
| C# / .NET | NUnit |
| JavaScript | Mocha y Chai (también Jest) |

---

## 2. Pruebas de integración

* Combinan componentes para validar **cómo se comunican entre sí**.
* Son clave porque varios desarrolladores programan módulos por separado, y al juntarlos pueden aparecer problemas de comunicación.

**Dos enfoques:**

* **De arriba hacia abajo (top-down):** se empieza por los módulos de arriba, los que **llaman** a otros, y se va bajando. Los módulos de abajo que todavía no existen se reemplazan con **stubs** (piezas falsas que devuelven una respuesta fija).
* **De abajo hacia arriba (bottom-up):** se empieza por los módulos de abajo, los más básicos que **son llamados** por otros, y se va subiendo. Para simular los de arriba se usan **drivers**.

> ✏️ **Corrección:** el video explica "arriba" como *"lo más importante"* (el carrito) y "abajo" como *"lo menos importante"* (clasificar productos). En realidad, arriba y abajo se refieren a la **jerarquía del código**, no a la importancia:
> - **Arriba:** por ejemplo, la pantalla de checkout, que llama a otros módulos.
> - **Abajo:** por ejemplo, el módulo que calcula el precio con impuestos o el que guarda en la base de datos.
>
> También se escribe **bottom-up** (*bottom* = fondo), no "button-up".

---

## 3. Pruebas de sistema

* Evalúan el **sistema completo** como una sola unidad, en un entorno lo más parecido al real, para confirmar que cumple los requisitos.
* Es el nivel en el que más trabaja un QA funcional.

**Qué se prueba a nivel de sistema** (ejemplos de la tienda en línea):

| Qué se prueba | Ejemplo |
| --- | --- |
| Funcionalidad | El usuario agrega un teléfono al carrito, paga y recibe la confirmación por correo |
| Interfaz de usuario | ¿Es fácil de usar desde el punto de vista del cliente? |
| Rendimiento | ¿La web responde rápido con muchos usuarios a la vez? |
| Seguridad | ¿Los datos de los usuarios están protegidos? |
| Compatibilidad | ¿Funciona igual en Chrome, Edge, Mac, iOS y Android? |
| Recuperación ante desastres | Si el servidor falla a mitad de una compra, ¿se pierde el pedido? |

> 💡 **El ejemplo de compatibilidad del video es muy bueno:** en Edge, las imágenes tardaron en cargar y, después de limpiar la caché, el error ya no se repitió. **Aun así es un bug y se reporta**, indicando que no siempre se repite. Esos errores que aparecen solo a veces son los más importantes de documentar bien.

> ✏️ **Corrección:** interfaz, rendimiento, seguridad y compatibilidad no son "subcategorías de la prueba de sistema". Son **tipos de prueba** (funcionales y no funcionales) que **se ejecutan en el nivel de sistema**. Recuerda la tabla de niveles y tipos del Día 1.

> ⚠️ **Importante sobre seguridad:** el video menciona ataques de diccionario (probar muchas combinaciones de usuario y contraseña) y ataques de denegación de servicio con Kali Linux. Eso **solo se hace en sistemas propios o con autorización por escrito**. Hacerlo en un sitio ajeno es un delito. Para practicar están Sauce Demo y otros sitios hechos para eso.

---

## 4. Smoke test vs. sanity test

### Smoke test (prueba de humo)
* Es una prueba **rápida y superficial** de las funciones básicas, que se hace **antes** de las pruebas detalladas.
* Sirve para saber si el software está lo bastante estable para empezar a probarlo a fondo.
* Si falla, se le avisa a los desarrolladores que el software no está listo y no se sigue probando.
* **Ejemplo:** ¿puedo iniciar sesión? ¿Se abre el menú? ¿Se envía un mensaje de contacto? Si sale un error 500, se detiene todo.

### Sanity test
* Se hace **después de un cambio pequeño o de corregir un error específico**.
* Se enfoca **solo en el área que se modificó**, para confirmar que funciona de forma razonable.
* **Ejemplo:** arreglaron el formulario de contactos que no enviaba mensajes. Reviso solo contactos: ¿se envía? ¿Valida el correo? No reviso toda la página.

| | Smoke | Sanity |
| --- | --- | --- |
| Cuándo | Antes de las pruebas detalladas, con cada versión nueva | Después de un cambio pequeño o de corregir un bug |
| Alcance | **Ancho y superficial:** lo básico de todo el sistema | **Estrecho y enfocado:** solo el área que cambió |
| Pregunta | ¿Está estable para probarlo? | ¿El cambio funciona bien? |

> ✏️ **Corrección:** el video dice que el sanity verifica que *"los cambios no afectaron otras partes del software"*. Eso es más bien **regresión**. El sanity se queda en el área que cambió. Tampoco lo confundas con el **re-test**: el re-test repite **exactamente el caso que falló** para confirmar que el bug se corrigió.

---

## 5. Pruebas de regresión

* Comprueban que los cambios recientes en el código **no rompieron funciones que ya andaban bien**.
* Son muy importantes en Agile, donde el código cambia seguido.
* **Ejemplo:** cambiaron Home, Cart y Login. Ejecuto una **batería de casos de prueba** (por ejemplo: el menú muestra Home, Contact, Cart, Log in y Sign up) y marco cada uno como aprobado o fallido.

**Pasos:**
1. **Identificar qué probar.** En aplicaciones grandes no se puede probar todo: se eligen las partes relacionadas con el cambio y los casos críticos.
2. **Armar el conjunto de casos de prueba,** con escenarios normales y casos borde.
3. **Automatizar los casos** cuando sea posible (Selenium, Playwright, etc.), porque la regresión se repite mucho.
4. **Ejecutar las pruebas** cada vez que hay un cambio.
5. **Analizar los resultados.** Si todo pasa, el cambio se considera seguro. Si algo falla, se investiga y se reporta el **defecto** para que el desarrollador lo corrija.
6. **Repetir el proceso** con cada cambio importante.

> ✏️ **Correcciones:**
> - **Paso 3:** la automatización ayuda mucho, pero **no es obligatoria**. En muchas empresas, sobre todo con un QA funcional, la regresión se hace a mano. Es lo que vas a hacer tú al principio.
> - **Paso 5:** decía *"corregir las pruebas"*. Lo que se corrige normalmente es **el defecto del software**. Solo se corrige la prueba si se descubre que la prueba estaba mal escrita.
> - **Paso 6:** decía que en un cambio pequeño *"nunca"* se hace regresión. No es tan absoluto: un cambio pequeño en una parte crítica (por ejemplo, el cálculo del total) puede romper muchas cosas. **El alcance se decide según el riesgo**, no solo según el tamaño del cambio.

**Consejos:**
* **Suite de pruebas robusta:** tener un conjunto ordenado de casos listos para ejecutar. Ejemplo: "iniciar sesión con usuario y contraseña válidos" y "mostrar un mensaje si son incorrectos".
* **Automatización eficiente:** que las pruebas automatizadas sean rápidas.
* **Control de versiones (Git):** para seguir los cambios del código de pruebas y colaborar con el equipo. Ya lo estás usando con GitHub.

---

## 6. Pruebas no funcionales

Están resumidas, con un ejemplo de cada una, en el archivo `08-Pruebas-no-funcionales.md`.

> 💡 **Del video, para recordar:** en el trabajo diario no se hacen todos los tipos. Depende del sistema, del tiempo y del riesgo, pero es importante conocerlos.
