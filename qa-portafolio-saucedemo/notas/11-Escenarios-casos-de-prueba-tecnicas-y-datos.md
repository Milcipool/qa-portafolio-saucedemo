# Escenarios, casos de prueba, técnicas y datos de prueba

> ✏️ **Cómo leer este archivo:** junta tus apuntes de *Escenario de prueba*, *Casos de prueba* y *Generación de datos*. Agregué una sección de **técnicas de diseño** porque **mañana las vas a usar** para escribir tus 20 casos de Sauce Demo. Las correcciones están marcadas con ✏️.

---

## 1. Escenario de prueba vs. caso de prueba

| | Escenario de prueba | Caso de prueba |
| --- | --- | --- |
| Qué es | **Qué** se va a probar, a alto nivel | **Cómo** se prueba, paso a paso |
| Tamaño | Una línea | Precondiciones, pasos, datos, resultado esperado |
| Relación | Un escenario tiene **varios** casos | Cada caso pertenece a un escenario |
| Ejemplo | "Verificar el inicio de sesión" | "Iniciar sesión con contraseña incorrecta muestra un mensaje de error" |

> ✏️ **Aclaración:** el video usa una plantilla de escenario con pasos, precondiciones y postcondiciones, casi igual a un caso de prueba. En la mayoría de las empresas, **el escenario es solo una línea** y el detalle va en los casos. Si en una entrevista te preguntan la diferencia, responde con esta tabla.

**Ejemplo (tuyo, de tus apuntes):**

**Escenario:** inicio de sesión en una red social
* CP-1: Iniciar sesión con credenciales correctas
* CP-2: Iniciar sesión con credenciales incorrectas
* CP-3: Varios intentos fallidos seguidos (¿se bloquea la cuenta?)

---

## 2. Partes de un caso de prueba

Tu ejemplo de login estaba bien hecho. Le faltaban algunos campos que se usan en el trabajo real:

| Campo | Ejemplo |
| --- | --- |
| **ID** | CP-001 |
| **Título** | Inicio de sesión con credenciales válidas |
| **Objetivo / descripción** | Verificar que un usuario registrado puede entrar en Chrome y Firefox |
| **Precondiciones** | El usuario tiene credenciales válidas; está en la pantalla de login |
| **Pasos** | 1. Escribir el usuario · 2. Escribir la contraseña · 3. Clic en "Iniciar sesión" |
| **Datos de prueba** | usuario: `standard_user` · contraseña: `secret_sauce` |
| **Resultado esperado** | Entra a la página principal |
| **Resultado obtenido** | (se llena al ejecutar) |
| **Estado** | Aprobado / Fallido / Bloqueado |
| **Prioridad** | Alta |

> ✏️ **Agregado:** **ID, datos de prueba, resultado obtenido, estado y prioridad** no estaban en tus apuntes. Tu plantilla `casos-de-prueba.csv` ya los tiene.

**Buenas prácticas (de tus notas del escenario):**
* Lenguaje sencillo, sin jerga: que cualquier persona lo entienda.
* Casos **independientes**: que uno no dependa de que otro se haya ejecutado antes.
* **Nunca** escribir contraseñas reales ni accesos a bases de datos en un caso de prueba. Bien visto en tus notas.

---

## 3. Técnicas para diseñar casos (para mañana)

> ✏️ **Agregado:** no estaba en tus apuntes, pero es lo que usarás mañana.

**a) Partición de equivalencia:** divides los valores posibles en grupos que el sistema trata igual, y pruebas **uno de cada grupo**.

Ejemplo: el código postal del checkout de Sauce Demo.
* Grupo válido: `10101` → debe aceptarlo
* Grupo vacío: `(vacío)` → debe mostrar un error
* Grupo con letras: `ABCDE` → ¿lo acepta? Si lo acepta, puede ser un bug

**b) Valores límite:** los errores suelen estar **en los bordes**. Si un campo acepta de 1 a 10 productos, pruebas **0, 1, 10 y 11**.

**c) Casos positivos y negativos:**
* **Positivo:** lo que debe funcionar (iniciar sesión bien).
* **Negativo:** lo que debe dar un error controlado (contraseña incorrecta, campo vacío).
* **Una buena suite tiene los dos.** Si solo pruebas lo que funciona, no encuentras bugs.

---

## 4. Generación de datos de prueba

* Es crear **datos falsos (sintéticos) que parecen reales** para probar sin usar información real de clientes.
* **Ejemplo (tuyo):** para probar un sistema de inventario se necesitan clientes, proveedores y productos. No se usan los reales porque son información sensible.

**Pasos:**
1. Identificar qué datos se necesitan
2. Diseñar su estructura (tipos de datos y cómo se relacionan)
3. Generarlos: al azar, con reglas o con herramientas
4. Validar que cumplan las reglas del negocio

**Herramientas:**

| Herramienta | Uso |
| --- | --- |
| Mockaroo | Genera datos en línea (nombres, correos, direcciones) y los exporta a Excel o SQL |
| Faker | Librería de Python (y JavaScript) para generar datos en código |
| SQL Data Generator | Llena bases de datos SQL Server con datos de prueba |
| Postman | Tiene variables como `{{$randomEmail}}` para generar datos al probar APIs |

> 💡 **Para ti:** en Mayol, con datos de facturación, esto tiene mucho sentido: nunca se prueba con facturas reales de clientes.
