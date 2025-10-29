# 🛍️ Ecommerce Zapatos — Usuarios y Permisos

Este script crea la base de datos **`ecommerce_zapatos`**, los usuarios del sistema y asigna los permisos según sus funciones.

---

## ⚙️ Contenido del script

**Archivo:** `01_DDL_DCL_EcommerceZapatos.sql`

Incluye:
- Creación de la base de datos.
- Usuarios: `admin`, `cajero`, `analista`, `desarrollador`.
- Asignación de permisos y límites (`MAX_QUERIES_PER_HOUR`).
- Procedimiento `VerMisPedidos` y función `CalcularTotalMensual`.
- Permisos de ejecución para los usuarios que lo requieren.

---

## 👥 Roles

| Usuario | Función principal |
|----------|------------------|
| **admin** | Control total del sistema |
| **cajero** | Registrar pedidos y ventas |
| **analista** | Consultar y generar reportes |
| **desarrollador** | Pruebas y mantenimiento técnico |

---

