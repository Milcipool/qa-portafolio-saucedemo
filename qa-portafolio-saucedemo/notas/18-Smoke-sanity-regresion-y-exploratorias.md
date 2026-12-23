# Smoke, sanity, regresión y pruebas exploratorias

> ✏️ **Cómo leer este archivo:** junta tus apuntes de *Sanity testing*, *Regression testing* y *Pruebas exploratorias*. En **sanity hay una corrección importante**: el video lo trató igual que el smoke test.

---

## 1. Sanity testing

> ✏️ **Corrección importante:** tus apuntes decían *"también conocido como smoke testing o build verification"*. Aquí hay que tener cuidado:
> - El **glosario del ISTQB** sí los trata como sinónimos, y por eso lo dice el video.
> - **En la mayoría de las empresas se distinguen**, y así lo suelen preguntar en entrevistas:

| | Smoke test (build verification) | Sanity test |
| --- | --- | --- |
| Cuándo | Con cada versión nueva, **antes** de probar a fondo | Después de un **cambio pequeño** o de corregir un bug |
| Alcance | **Ancho y superficial:** lo básico de todo el sistema | **Estrecho y enfocado:** solo el área que cambió |
| Pregunta | ¿Está estable para probarlo? | ¿El cambio funciona bien? |

> 💡 **Respuesta segura para una entrevista:** "Algunos los usan como sinónimos, como el glosario del ISTQB. En la práctica, el smoke es una revisión rápida de todo el sistema cuando llega una versión nueva, y el sanity es una revisión enfocada en el área que cambió."

**Pasos (tuyos):**
1. Entender qué cambió y los requisitos
2. Elegir los escenarios de esa área
3. Preparar el entorno
4. Ejecutar las pruebas
5. Comparar los resultados con lo esperado
6. Decidir: **¿se sigue con las pruebas completas o se devuelve a los desarrolladores?**

> ✏️ **Corrección:** el paso 6 decía *"la app está lista para salir a producción"*. Un sanity es demasiado corto para decidir eso. Lo que decide es si **vale la pena seguir probando**.

**Consejos:** automatizar cuando se pueda, enfocarse en lo crítico, documentar lo que se probó y dar retroalimentación rápida.

---

## 2. Pruebas de regresión

* Comprueban que **los cambios nuevos no rompieron lo que ya funcionaba**.

**Cómo se hacen (tuyo):**
1. Seleccionar los casos de prueba (los relacionados con el cambio y los críticos)
2. Automatizar si es posible
3. Ejecutar las pruebas
4. Comparar los resultados con los de la versión anterior
5. Repetir en cada versión
6. Llevar control de versiones
7. Optimizar los casos: quitar los repetidos o los que ya no sirven

**Ejemplo (tuyo), al pasar de la versión 1.19 a la 2.0:**

| # | Caso | Resultado esperado | Estado |
| --- | --- | --- | --- |
| 1 | La página web carga | La página principal se muestra completa en menos de 3 segundos | ✅ Aprobado |
| 2 | Los enlaces funcionan | Cada enlace abre su página, sin errores 404 | ✅ Aprobado |
| 3 | Los formularios funcionan | Se envían con datos válidos y muestran errores con datos inválidos | ✅ Aprobado |
| 4 | La página es responsiva | Se ve bien en computadora, tablet y celular | ✅ Aprobado |

> ✏️ **Corrección:** el *resultado esperado* estaba vacío. **Sin resultado esperado no se puede decidir si un caso pasa o falla.** Lo completé con ejemplos.

---

## 3. Pruebas exploratorias

* El QA **explora el software libremente**, aprendiendo cómo funciona y diseñando pruebas sobre la marcha.

> ✏️ **Agregado:** tus apuntes tenían los títulos, pero sin contenido. Lo completé en una línea cada uno.

**Características:**
1. **No hay casos escritos antes:** se prueba sobre la marcha.
2. **Adaptabilidad:** lo que encuentras decide qué pruebas después.
3. **Usa la experiencia del QA:** su intuición sobre dónde puede fallar.
4. **Encuentra defectos que los casos escritos no cubren.**

**Cómo se hacen:**
1. **Entender el contexto:** qué hace la aplicación y para quién.
2. **Definir una misión** (*charter*): por ejemplo, "Explorar el checkout buscando problemas con los datos del cliente".
3. **Poner un tiempo límite:** normalmente de 30 a 90 minutos.
4. **Explorar e interactuar:** probar caminos raros, datos extraños, botón Atrás, recargar la página.
5. **Registrar** lo que se probó y los defectos encontrados.
6. **Repetir** con otra misión.

> ✏️ **Aclaración:** "libre" **no significa desordenado**. Se hace con una misión, un tiempo límite y notas. Si no se anota lo que se probó, no hay forma de reportarlo.

> 💡 **Para mañana:** tu plan de pruebas incluye **30 minutos de exploración por módulo** en Sauce Demo. Ahí suelen salir los bugs más interesantes.
