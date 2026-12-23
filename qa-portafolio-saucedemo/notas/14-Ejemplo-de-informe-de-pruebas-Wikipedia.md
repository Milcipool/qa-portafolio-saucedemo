# Ejemplo de informe de pruebas: Wikipedia

> ⚠️ **Importante:** este informe es el **ejemplo del instructor del video**, no un trabajo tuyo. Está bien guardarlo para estudiar, pero **no lo presentes en tu portafolio ni en una entrevista como si lo hubieras hecho tú**. Tu informe real va a ser el de Sauce Demo, en el `README.md` del portafolio.
>
> Lo dejé casi igual y marqué con ✏️ lo que un informe profesional debería tener distinto. Así te sirve de modelo para escribir el tuyo.

---

# Informe de pruebas de funcionalidad de Wikipedia — Versión 1.0

> ✏️ **Faltan los datos de identificación.** Un informe real empieza con:
>
> | Campo | Ejemplo |
> | --- | --- |
> | Proyecto | Wikipedia en español |
> | Fechas de prueba | 10 al 12 de diciembre de 2026 |
> | Responsable | Nombre del QA |
> | Entorno | Windows 11, Android 14 |
> | Navegadores | Chrome 131, Firefox 133, Safari 18, Edge 131 |

## Resumen
Se llevaron a cabo pruebas funcionales y de usabilidad en Wikipedia, en distintos escenarios y dispositivos. A continuación se resumen los resultados.

> ✏️ **Corrección:** decía *"pruebas exhaustivas"*. Por el **principio 1**, ninguna prueba es exhaustiva. Un QA no debe escribir esa palabra en un informe.

## Pruebas realizadas
* **Navegación:** se recorrieron distintas secciones y categorías, comprobando que las páginas cargaran correctamente.
* **Búsqueda:** se buscaron términos específicos para evaluar la precisión y relevancia de los resultados.
* **Edición de contenido:** se hicieron ediciones de prueba para verificar el sistema de edición.
* **Enlaces internos:** se comprobó que los enlaces internos funcionaran en varias páginas.
* **Dispositivos y navegadores:** se probó en Chrome, Firefox, Safari y Edge, y en celulares, para evaluar el diseño adaptable.

> ⚠️ **Sobre la edición de contenido:** editar artículos reales de Wikipedia "para probar" afecta a otros usuarios y se considera vandalismo. Para eso Wikipedia tiene una página de práctica llamada **"Zona de pruebas"**. En cualquier sistema real, solo se prueba donde hay permiso.

> ✏️ **Faltan las métricas.** Un informe siempre tiene números:
>
> | Métrica | Valor |
> | --- | --- |
> | Casos de prueba ejecutados | 25 |
> | Aprobados | 24 |
> | Fallidos | 1 |
> | Bugs reportados | 1 (severidad media) |

## Resultados
* **Navegación:** todas las secciones y páginas cargaron sin problemas.
* **Búsqueda:** los resultados fueron precisos y relevantes.
* **Edición de contenido:** las ediciones se guardaron y se mostraron correctamente.
* **Enlaces internos:** la mayoría funcionó, pero el enlace "Referencias" de la página "Historia de la Informática" lleva a un error 404.
* **Dispositivos y navegadores:** el sitio funcionó en todos los navegadores probados y se mostró bien en celulares.

## Bugs encontrados

| ID | Descripción | Severidad | Prioridad | Estado |
| --- | --- | --- | --- | --- |
| BUG-001 | El enlace "Referencias" de la página "Historia de la Informática" lleva a un error 404 | Media | Media | Abierto |

> ✏️ **Agregado:** el bug ahora tiene **ID, severidad, prioridad y estado**, como en Jira.

## Recomendaciones
Corregir el enlace roto "Referencias" para mejorar la experiencia del usuario y el acceso a la información del artículo.

## Conclusión
Wikipedia funcionó correctamente en la mayoría de las áreas probadas. Se recomienda corregir el problema encontrado para asegurar la calidad y accesibilidad del contenido.
