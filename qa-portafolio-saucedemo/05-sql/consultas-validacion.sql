-- ============================================================
-- Consultas de validación de datos (SQL para QA)
-- Autor: Milcíades Montes de Oca
--
-- Base de ejemplo de una tienda:
--   clientes(id, nombre, email)
--   productos(id, nombre, precio)
--   pedidos(id, cliente_id, fecha, total)
--   detalle_pedido(id, pedido_id, producto_id, cantidad, precio_unitario)
--
-- Cada consulta responde una pregunta de QA. Para practicar puedes
-- crear estas tablas en https://sqliteonline.com o en SQLZoo.
-- ============================================================

-- 1. ¿El pedido que hice en la pantalla quedó guardado?
SELECT *
FROM pedidos
WHERE cliente_id = 1
ORDER BY fecha DESC;

-- 2. ¿Hay clientes con el email duplicado?
SELECT email, COUNT(*) AS veces
FROM clientes
GROUP BY email
HAVING COUNT(*) > 1;

-- 3. ¿El total de cada pedido coincide con la suma de su detalle?
SELECT p.id, p.total,
       SUM(d.cantidad * d.precio_unitario) AS total_calculado
FROM pedidos p
JOIN detalle_pedido d ON d.pedido_id = p.id
GROUP BY p.id, p.total
HAVING p.total <> SUM(d.cantidad * d.precio_unitario);

-- 4. ¿Hay pedidos sin cliente (registros huérfanos)?
-- TODO: escribir con LEFT JOIN y WHERE ... IS NULL

-- 5. ¿Hay productos con precio vacío, cero o negativo?
-- TODO

-- 6. ¿Hay clientes sin email?
-- TODO

-- 7. ¿Cuántos pedidos tiene cada cliente?
-- TODO

-- 8. ¿Qué productos nunca se han vendido?
-- TODO

-- 9. ¿Hay pedidos con fecha en el futuro?
-- TODO

-- 10. ¿Hay detalles de pedido con cantidad cero o negativa?
-- TODO
