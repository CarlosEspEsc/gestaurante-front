# gestaurante-front

Front-end de la Aplicación de Gestaurante - React + Vite SPA

## 🚀 Inicio Rápido

### Desarrollo Local

```bash
npm install
npm run dev
```

Abre http://localhost:5173

### Testing con Docker

```bash
./run-local.sh http://localhost:3000 3000
```

Abre http://localhost:3000

### Despliegue en Orkestr

Lee [QUICK_START.md](./QUICK_START.md) para una guía rápida.

Lee [DEPLOYMENT_CHECKLIST.md](./DEPLOYMENT_CHECKLIST.md) para instrucciones detalladas.

## 📋 Variantes de Rutas

La aplicación tiene tres áreas principales:

### 🏠 Cliente Público
- Home
- Catálogo de platos
- Menú QR por mesa
- Pedido online
- Cuenta de cliente
- Historial de pedidos

### 👨‍💼 Staff
- Dashboard
- Gestión de mesas
- Pedidos en cocina/sala
- Pedidos online
- Facturas
- Clientes

### 🔧 Admin
- Dashboard administrativo
- Gestión de empleados
- CRUD de platos
- CRUD de categorías e ingredientes
- Facturas y reportes

## 📚 Documentación

- **[QUICK_START.md](./QUICK_START.md)** - Guía rápida de despliegue
- **[DEPLOYMENT_CHECKLIST.md](./DEPLOYMENT_CHECKLIST.md)** - Checklist detallado
- **[DEPLOYMENT.md](./DEPLOYMENT.md)** - Documentación completa
- **[AGENTS.md](./AGENTS.md)** - Arquitectura del proyecto

## 🛠 Stack Técnico

- **React 19** - Framework UI
- **Vite** - Build tool y dev server
- **React Router v7** - Enrutamiento
- **Vitest + MSW** - Testing
- **ESLint** - Code quality
- **Cloudinary** - Gestión de imágenes

## 🌍 Variables de Entorno

### Desarrollo
```env
VITE_API_HOST=http://localhost:3000
VITE_CLOUDINARY_CLOUD_NAME=dfhtelvmc
```

### Producción (Orkestr)
```env
VITE_API_HOST=https://gestaurante-back.orkestr.run
VITE_CLOUDINARY_CLOUD_NAME=dfhtelvmc
```

## 📦 Scripts

```bash
npm run dev          # Desarrollo local
npm run build        # Build para producción
npm run preview      # Preview de la build
npm run test         # Tests
npm run test:run     # Tests de una sola pasada
npm run lint         # ESLint
```

## 🐳 Docker

```bash
# Build imagen
docker build -t gestaurante-front .

# Ejecutar localmente
docker run -p 3000:3000 gestaurante-front

# Ejecutar con script
./run-local.sh http://localhost:3000 3000
```

## 🔗 Conexión con Backend

El frontend se conecta automáticamente al backend usando la variable `VITE_API_HOST`:

- En desarrollo: `http://localhost:3000`
- En Orkestr: `https://gestaurante-back.orkestr.run`

## ✨ Estado del Proyecto

### Completado ✅
- Autenticación de empleados y clientes
- Catálogo público
- Menú QR por mesa
- Pedido online
- Paneles de staff
- Facturación básica

### En Desarrollo 🚧
- Panel separado para cocina
- Mejoras en UX

## 🆘 Troubleshooting

### "Cannot connect to API"
1. Verifica que `VITE_API_HOST` está correcto
2. Comprueba que el backend está online
3. Abre la consola (F12) para ver el error exacto

### "Images not loading"
1. Verifica `VITE_CLOUDINARY_CLOUD_NAME` es correcto
2. Comprueba que las imágenes están en Cloudinary

## 📞 Soporte

Para más detalles, consulta:
- [AGENTS.md](./AGENTS.md) - Estructura del código
- [DEPLOYMENT.md](./DEPLOYMENT.md) - Troubleshooting
- Backend: [https://gestaurante-back.orkestr.run](https://gestaurante-back.orkestr.run)

---

## Plan pendiente: paneles internos

Este bloque recoge un plan de trabajo acordado para la rama `juan-platos-public`.
Solo deben quedar aqui las piezas que siguen pendientes o a medias.

### STAFF

#### Cocina
- Crear una ruta propia de cocina, separada de `Pedidos`.
- Los cocineros verán los pedidos que les han llegado a cocina.
- Podrán marcar líneas o pedidos como listos para servir.
- `Administrador` también tendrá acceso a esta vista.

### ADMIN

#### Platos
- Mantener el CRUD de platos como provisional mientras no exista backend definitivo.
- El módulo debe seguir mostrando el warning de `INCOMPLETO`.

### Restricciones y decisiones ya tomadas
- La rama objetivo es `juan-platos-public`.
- La vista de cocina irá en una ruta separada.
- `Cerrar mesa` debe facturar todos los pedidos de esa mesa.
- El marcado parcial se hace por línea de pedido.

## Roadmap futuro: experiencia cliente y pedido online

Este bloque recoge el plan de evolución general del proyecto para la parte pública y para el futuro canal de pedido online.
No implica que todo deba implementarse de golpe. La recomendación es hacerlo por fases.

### Resumen
- Consolidar primero el catálogo real: platos, categorías, ingredientes, disponibilidad, imágenes y alérgenos.
- Cerrar el flujo QR de mesa ya iniciado para que el cliente pueda pedir de forma fiable desde `/mesa/:id`.
- Preparar después el pedido online sin registro para recogida.
- Añadir más adelante `delivery` y pago online opcional, una vez el flujo base esté estable.

### Mejoras prioritarias de front

#### Parte pública
- Elevar la carta pública a producto real:
  - navegación por tipo
  - filtros
  - búsqueda
  - badges de alérgenos
  - disponibilidad visible
- Mejorar home, contacto y about con más jerarquía comercial y llamadas a la acción más útiles.
- Añadir estados UX coherentes:
  - loading
  - vacío
  - error recuperable
  - sesión expirada
  - producto no disponible

#### Flujo QR de cliente
- Terminar de conectar la carta real al flujo QR.
- Revisar el histórico visible del cliente y su presentación final.
- Endurecer estados UX de expiración, bloqueo y reintento.

#### Checkout futuro de cliente
- Preparar una experiencia sin registro obligatorio.
- Pedir solo los datos mínimos necesarios.
- Permitir en el futuro elegir entre:
  - recogida
  - delivery
- Permitir pago opcional:
  - online
  - en local

### Plan por fases

#### Fase 1: QR de mesa completo
- Conectar la carta real al flujo público de mesa.
- Rematar la experiencia final del histórico y del estado del pedido enviado.

#### Fase 2: pedido online para recogida
- Crear un flujo público de pedido sin registro.
- Mantener carrito local hasta confirmación final.
- Persistir el pedido solo al enviarlo.
- Mostrar un identificador público temporal para consultar el estado del pedido.

#### Fase 3: delivery y pago online opcional
- Añadir dirección, zonas y coste de envío.
- Añadir selector de método de pago.
- Integrar pasarela de pago sin obligar al usuario a crear cuenta.
- Mantener la alternativa de pago en local cuando el canal lo permita.

#### Fase 4: mejoras comerciales
- repetición rápida de pedido
- promociones o códigos descuento
- favoritos
- notificaciones
- reserva online

### Decisiones ya fijadas
- El canal cliente no debe usar JWT interno de staff/admin.
- El cliente no necesita registro para pedir.
- El carrito es un borrador local, no una fuente de verdad persistente.
- El pedido definitivo vive en backend solo a partir del envío.
- El histórico económico debe depender del snapshot de pedido/factura, no del precio actual del plato.

### Ya implementado
- CRUD real de mesas en staff/admin.
- Detalle real de mesa con pedidos y cierre de mesa.
- Gestor real de facturas en admin con impresión y envío por email.
- Capa HTTP compartida con logout automatico ante `401/403`.
- Flujo QR con sesion publica de mesa y carrito persistido en `localStorage`.
