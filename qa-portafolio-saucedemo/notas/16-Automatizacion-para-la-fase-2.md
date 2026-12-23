# Automatización de pruebas (para la fase 2)

> ✏️ **Cómo leer este archivo:** junta tus apuntes de *Automation testing*, *Automatización con Scrum* y *Backend automation*. Estaban bien y casi no tienen correcciones. **No es prioridad ahora**: la vacante pide automatización solo como "deseable". Lo retomas en febrero.

---

## 1. Automation testing

* Ejecutar casos de prueba **automáticamente**, con una herramienta y scripts.

**Ventajas**
1. Eficiencia
2. Repetibilidad
3. Reutilización
4. Mayor cobertura
5. Ahorro de costos a largo plazo
6. Detección temprana de defectos

**Desventajas**
1. Al principio consume mucho tiempo
2. Las pruebas complejas son difíciles de automatizar
3. Mantener los scripts cuesta
4. Las pruebas de interfaz de usuario son frágiles
5. No reemplaza por completo las pruebas manuales

> ✏️ **Aclaración del punto 4:** las pruebas automáticas de la interfaz se rompen fácil. Si el desarrollador cambia de lugar un botón o su nombre, el script falla aunque la página funcione bien. Además, un script no puede juzgar si algo "se ve bien" o es cómodo de usar: eso lo hace una persona.

---

## 2. Automatización en un equipo Scrum

**Para qué sirve:**
1. Mejorar la calidad del software
2. Liberar a los testers para tareas más estratégicas, como las pruebas exploratorias
3. Hacer más eficiente el desarrollo

**Pasos:** planificar → desarrollar → ejecutar → mantener la automatización.

**Consejos:**
1. Empezar con pruebas simples, por ejemplo el login
2. Trabajar en colaboración con los desarrolladores
3. Usar las herramientas adecuadas para el proyecto

> 💡 **Para ti:** en Scrum, lo ideal es que la **regresión** esté automatizada y que se ejecute sola en cada sprint.

---

## 3. Backend y su automatización

* **Backend:** la parte del sistema que **el usuario no ve**: servidor, base de datos, lógica del negocio, seguridad e integraciones con otros sistemas.
* **Backend automation:** automatizar tareas que ocurren en el backend: gestión de base de datos, procesamiento de datos, integración de sistemas, gestión de usuarios, procesos de negocio y flujos de trabajo.

> ✏️ **Aclaración:** eso es automatizar **tareas** del negocio. Para un QA, **probar** el backend significa sobre todo dos cosas, y **las dos están en tu ruta**:
> - **Probar APIs** con Postman (jueves 24): comprobar que el servidor responde bien.
> - **Validar la base de datos** con SQL Server (sábado 26): comprobar que los datos se guardan bien.
>
> Cuando una empresa dice "automatización de backend" en una vacante de QA, casi siempre se refiere a automatizar pruebas de API.
