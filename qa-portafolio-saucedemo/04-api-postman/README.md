# Pruebas de API con Postman

**API:** [Restful Booker](https://restful-booker.herokuapp.com/apidoc/index.html), una API de reservas de hotel hecha para practicar.

Cuando termines, exporta la colección desde Postman (clic derecho en la colección → Export) y guárdala aquí como `restful-booker.postman_collection.json`.

## Requests que vas a probar

| # | Método | Endpoint | Qué valida | Estado |
| --- | --- | --- | --- | --- |
| 1 | GET | `/ping` | La API está activa | Pendiente |
| 2 | POST | `/auth` | Devuelve un token con usuario válido | Pendiente |
| 3 | POST | `/auth` | No devuelve token con contraseña incorrecta | Pendiente |
| 4 | GET | `/booking` | Lista de reservas, código 200 | Pendiente |
| 5 | POST | `/booking` | Crea una reserva y devuelve su ID | Pendiente |
| 6 | GET | `/booking/{id}` | Los datos coinciden con los enviados | Pendiente |
| 7 | PUT | `/booking/{id}` | Actualiza con token | Pendiente |
| 8 | PUT | `/booking/{id}` | Falla sin token | Pendiente |
| 9 | DELETE | `/booking/{id}` | Borra con token | Pendiente |
| 10 | GET | `/booking/{id}` | Ya no existe después de borrar (404) | Pendiente |

## Ejemplo de validación en la pestaña Tests

```javascript
pm.test("El código de respuesta es 200", function () {
    pm.response.to.have.status(200);
});

pm.test("La respuesta tiene un bookingid", function () {
    const datos = pm.response.json();
    pm.expect(datos).to.have.property("bookingid");
});
```

Guarda el `bookingid` en una variable para usarlo en los siguientes requests:

```javascript
pm.collectionVariables.set("bookingid", pm.response.json().bookingid);
```
