# Pruebas funcionales, no funcionales y web testing

> ✏️ **Cómo leer este archivo:** junta tus apuntes de *Pruebas funcionales y no funcionales*, *Web testing* y el ejemplo de *Pruebas funcionales en Wikipedia*. La lista de funcionales tiene una corrección importante.

---

## 1. Funcionales vs. no funcionales

> ✏️ **Corrección importante:** tu lista ponía **UAT, Unit e Integration** como tipos de prueba funcional, junto a smoke, sanity y regresión. Es el mismo punto de la tabla del Día 1: son **grupos distintos**.

| Grupo | Qué responde | Ejemplos |
| --- | --- | --- |
| **Niveles** | ¿Qué tamaño del sistema pruebo? | Unit (unitaria), Integration (integración), System (sistema), **UAT** (aceptación del usuario) |
| **Tipo: funcional** | ¿Hace lo que debe? | Probar que el login, el carrito y el pago funcionen |
| **Tipo: no funcional** | ¿Qué tan bien lo hace? | Load, Performance, Stress, Security, **Accessibility** |
| **Según el momento o el cambio** | ¿Cuándo y por qué se prueba? | Smoke, Sanity, Regression, Re-test |
| **Según la forma** | ¿Con guion o sin él? | Con casos escritos o **Exploratory** |

**No funcionales de tu lista:**
* **Load (carga):** el sistema con la cantidad de usuarios esperada.
* **Performance (rendimiento):** velocidad y tiempos de respuesta.
* **Stress (estrés):** llevar el sistema **más allá** de su límite para ver cuándo y cómo falla.
* **Security (seguridad):** protección de datos y resistencia a ataques.
* **Accessibility (accesibilidad):** que lo puedan usar personas con discapacidad, por ejemplo con lector de pantalla o solo con teclado.

> 💡 **Bien que anotaste accesibilidad:** no estaba en las notas anteriores y cada vez se pide más.

---

## 2. Web testing

* Pruebas de sitios y aplicaciones web.

> ✏️ **Agregado:** tus apuntes tenían solo los títulos. Agregué qué revisar en cada uno y un ejemplo con Sauce Demo.

| Tipo | Qué se revisa | Ejemplo en Sauce Demo |
| --- | --- | --- |
| Funcionalidad | Que cada función haga lo que debe | Agregar al carrito suma el producto |
| Usabilidad | Que sea fácil de usar | ¿Se entiende cómo terminar la compra? |
| Rendimiento | Velocidad de carga | `performance_glitch_user` tarda mucho en entrar |
| Seguridad | Protección de datos y accesos | ¿Se puede entrar a `/inventory.html` sin iniciar sesión? |
| Compatibilidad | Distintos navegadores y dispositivos | Chrome, Firefox y la vista de celular |
| Contenido | Textos, imágenes y precios correctos | ¿La imagen corresponde al producto? |
| Enlaces | Que ningún enlace esté roto | El menú y los enlaces de redes sociales |

> 💡 **Para mañana:** esta tabla es una lista de ideas para tus 20 casos de prueba. El ejemplo de seguridad (entrar escribiendo la dirección directamente, sin iniciar sesión) es un caso negativo muy bueno para el portafolio.

---

## 3. Ejemplo del video: pruebas funcionales en Wikipedia

> ⚠️ **Importante:** igual que el informe de Wikipedia, este es el **ejemplo del instructor**. Guárdalo para estudiar, pero no lo presentes como trabajo tuyo. Tu equivalente es Sauce Demo.

**Proceso que sigue el ejemplo:**
1. **Planificación:** identificar las funciones clave (búsqueda, navegación, contenido, edición) y definir escenarios.
2. **Ejecución:** navegación, búsqueda, contenido, formularios e interactividad (botones Editar, Historial, Enlaces).
3. **Dispositivos y navegadores:** Chrome, Firefox, Safari, Edge y celular.
4. **Registro y reporte:** documentar el error 404 del enlace "Referencias" y preparar el informe.

> ✏️ **Detalles que un QA no debe dejar pasar:**
> - El caso 3 (*"Pruebas de contenido"*) **no tiene resultado**. Todo caso ejecutado debe quedar como aprobado, fallido o bloqueado.
> - El ejemplo **encontró un 404 en los enlaces**, pero ningún caso aparece como fallido. Si el enlace "Referencias" falló, el caso de contenido o de enlaces debía marcarse **FAILED** y enlazarse al bug.
> - **Editar páginas reales de Wikipedia** para probar afecta a otros usuarios. Para eso existe la página de práctica "Zona de pruebas".
