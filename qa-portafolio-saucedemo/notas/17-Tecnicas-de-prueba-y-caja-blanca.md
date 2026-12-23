# Técnicas de prueba de software y caja blanca

> ✏️ **Cómo leer este archivo:** tus apuntes de técnicas estaban **muy bien**, sobre todo la tabla de decisión de la biblioteca. Solo completé lo que faltaba. En **caja blanca** agregué el código del video, que explica por qué tus resultados eran correctos.

Las técnicas sirven para **diseñar mejores casos de prueba con menos casos**, porque probarlo todo es imposible (principio 1).

---

## 1. Análisis de valores límite (BVA, *Boundary Value Analysis*)

* Los errores suelen estar **en los bordes** de los rangos permitidos.
* Se prueban los valores justo en el límite, justo antes y justo después.

**Ejemplo (tuyo):** un campo acepta de 1 a 10.
* Límite inferior: **0** (no válido), **1** (válido), **2** (válido)
* Límite superior: **9** (válido), **10** (válido), **11** (no válido)

> 💡 **Para mañana en Sauce Demo:** el carrito no tiene un límite visible, pero el código postal y los nombres del checkout sí se prestan a probar valores vacíos, de 1 carácter y muy largos.

---

## 2. Partición de equivalencia

* Divides los valores posibles en **grupos (clases)** que el sistema trata igual, y pruebas **un valor de cada grupo**.

**Ejemplo (tuyo):**

| Rango | Clase | Valor elegido |
| --- | --- | --- |
| Menor que 1 | No válido | -2 |
| 1 a 10 | Válido | 3 |
| 11 a 19 | No válido | 15 |
| 20 a 30 | Válido | 25 |
| Mayor que 30 | No válido | 45 |

> 💡 **Combinadas:** en la práctica se usan juntas. La partición elige un valor del centro de cada grupo y los valores límite prueban los bordes entre grupos.

---

## 3. Tabla de decisión (causa y efecto)

* Para funciones donde **el resultado depende de varias condiciones combinadas**.

**Ejemplo (tuyo), préstamo en una biblioteca.** Condiciones: tipo de usuario, tipo de libro y estado del libro.

| Usuario | Libro | Estado | Acción esperada |
| --- | --- | --- | --- |
| Estudiante | Ficción | Disponible | Permitir préstamo |
| Estudiante | Ficción | Prestado | Denegar préstamo |
| Estudiante | No ficción | Disponible | Permitir préstamo |
| Estudiante | No ficción | Prestado | Denegar préstamo |
| Estudiante | Referencia | Disponible | Denegar préstamo |
| Profesor | Ficción | Disponible | Permitir préstamo |
| Profesor | Ficción | Prestado | Denegar préstamo |
| Profesor | No ficción | Disponible | Permitir préstamo |
| Profesor | No ficción | Prestado | Denegar préstamo |
| Profesor | Referencia | Disponible | Permitir préstamo |
| Miembro público | Ficción | Disponible | Permitir préstamo |
| Miembro público | Ficción | Prestado | Denegar préstamo |
| Miembro público | No ficción | Disponible | Permitir préstamo |
| Miembro público | No ficción | Prestado | Denegar préstamo |
| Miembro público | Referencia | Disponible | Denegar préstamo |

**Cada fila es un caso de prueba.** Así no se escapa ninguna combinación importante.

> 💡 **Ojo de QA:** a la tabla le falta una combinación: **libro de referencia prestado**. ¿Qué debería pasar? Encontrar estas combinaciones faltantes en los requisitos es parte del trabajo del QA: se le pregunta al analista o al Product Owner.

---

## 4. Transición de estados

* Para sistemas que **cambian de estado** según lo que hace el usuario, y donde una misma acción da resultados distintos según el estado.

**Ejemplo (tuyo), inicio de sesión** (*AUT = Application Under Test, la aplicación que se está probando*):

```
[Desconectado] --login correcto--> [Conectado]
[Desconectado] --login incorrecto--> [1 intento fallido]
[1 intento fallido] --login incorrecto--> [2 intentos fallidos]
[2 intentos fallidos] --login incorrecto--> [Cuenta bloqueada]
[Cuenta bloqueada] --login correcto--> sigue [Cuenta bloqueada]
```

> ✏️ **Agregado:** el diagrama de estados. El caso más interesante es el último: **con la cuenta bloqueada, ni la contraseña correcta debe dejar entrar**. Ese tipo de caso es donde suelen aparecer bugs.

---

## 5. Adivinación de errores (*error guessing*)

* Se basa en la **experiencia** del QA para adivinar dónde podría haber errores.

> ✏️ **Agregado, ejemplos típicos:** campos vacíos, espacios al inicio o al final, caracteres especiales (`ñ`, `'`, `<`), números negativos, fechas imposibles (31 de febrero), doble clic en "Pagar", botón "Atrás" del navegador a mitad de una compra.

> 💡 **Tu ventaja:** de Mayol ya sabes dónde suelen fallar los datos de facturación: montos con decimales, descuentos y cantidades en cero. Eso es *error guessing* con experiencia real.

---

## 6. Pruebas de caja blanca

* Evalúan **el código interno** del programa. Las hacen sobre todo los desarrolladores.

**Cómo se hacen:**
1. Analizar el flujo del código (los caminos posibles: cada `if`, cada ciclo)
2. Diseñar casos que recorran esos caminos
3. Ejecutar las pruebas
4. Medir la **cobertura**: qué porcentaje del código se ejecutó

**Ejemplo del video: la función `sumaSoloPositivos` (en Python)**

```python
def sumaSoloPositivos(num1, num2):
    if(num1 > 0):                 # Camino A: num1 es positivo
        resultado = num1 + num2   #   -> suma los dos
    else:                         # Camino B: num1 es 0 o negativo
        resultado = num2          #   -> ignora num1 y devuelve solo num2
    return resultado
```

Esta función **no es una suma normal**. Si el primer número no es positivo, lo descarta. Por eso los resultados esperados son estos:

| Caso | Entrada | Camino del código | Resultado esperado |
| --- | --- | --- | --- |
| 1. Primer número positivo | (3, 4) | A (`if`) | **7** |
| 2. Primer número negativo | (-3, 7) | B (`else`) | **7** |
| 3. Los dos negativos | (-3, -5) | B (`else`) | **-5** |

> ✏️ **Rectificación:** antes te había dicho que -3 + 7 = 7 y -3 + (-5) = -5 eran errores de cálculo. **Me equivoqué yo:** con el código a la vista, **tus apuntes estaban bien**. La función ignora el primer número cuando no es positivo.
>
> Y justamente eso es lo que enseña la **caja blanca**: **el resultado esperado sale de cómo está programada la función, no de lo que uno supone**. Sin ver el código, cualquiera habría esperado 4 y -8.

**Por qué es caja blanca:** los casos se eligieron **mirando el código**, para que cada camino se ejecute al menos una vez. El caso 1 entra por el `if` y los casos 2 y 3 por el `else`. Con eso se logra **100% de cobertura de decisión**: las dos ramas del `if` quedaron probadas.

> 💡 **Ojo de QA, casos que faltan:**
> - **Valor límite:** `(0, 5)`. El código usa `num1 > 0`, así que el 0 va por el `else` y devuelve **5**. ¿Eso es lo que se quería, o el 0 debía sumarse? Hay que preguntarlo.
> - **Requisito ambiguo:** `(3, -5)` devuelve **-2**. Si la función se llama "suma **solo positivos**", ¿no debería ignorar también el -5? El código solo revisa `num1`, nunca `num2`. Esto se le pregunta al desarrollador o al analista: puede ser un bug.
>
> Encontrar preguntas así, mirando qué revisa y qué no revisa el código, es el valor de la caja blanca.
