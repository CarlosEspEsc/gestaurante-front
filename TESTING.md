# 🧪 Testing Manual del Frontend

## 1. Probar Localmente antes de Orkestr

### Con npm (Recomendado)

```bash
cd gestaurante-front
npm install
npm run dev
```

Abre http://localhost:5173

### Con Docker

```bash
./run-local.sh http://localhost:3000 3000
```

Abre http://localhost:3000

## 2. Verificar Configuración

Ejecuta el script de verificación:

```bash
./check-config.sh
```

Debería mostrar:
- ✓ Todos los archivos presentes
- ✓ Variables de entorno correctas
- ✓ Estructura de directorios

## 3. Pruebas en el Navegador

### Abrir la Consola
Presiona `F12` → Tab "Console"

### Verificar Variables de Entorno
Ejecuta en la consola:
```javascript
// Debería mostrar la URL del API
import.meta.env.VITE_API_HOST
```

Resultado esperado:
```
http://localhost:3000           // en desarrollo local
https://gestaurante-back.orkestr.run  // en Orkestr
```

### Probar Conexión al Backend

Ejecuta en la consola:
```javascript
// Hacer un request de prueba
fetch(import.meta.env.VITE_API_HOST + '/api/PublicCatalog/platos')
  .then(r => r.json())
  .then(d => console.log('✓ Backend OK:', d))
  .catch(e => console.log('✗ Error:', e.message))
```

Resultado esperado:
- ✓ Un array de platos JSON
- ✗ Error de CORS (significa que el backend rechaza la solicitud - verificar en el backend)
- ✗ Network error (el backend no está online)

### Verificar Imágenes de Cloudinary

En la consola:
```javascript
// Debería retornar el cloud name
import.meta.env.VITE_CLOUDINARY_CLOUD_NAME
```

Resultado esperado:
```
dfhtelvmc
```

## 4. Pruebas de Funcionalidad

### Home Page
1. Abre http://localhost:5173
2. Debería mostrar el header y navegación
3. Verifica en la consola que no hay errores rojos

### Catálogo de Platos
1. Haz click en "Menú" o navega a `/platos`
2. Debería cargar un listado de platos
3. Las imágenes deben verse correctamente
4. En Network (F12) verifica que /api/PublicCatalog/platos retorna 200

### Login de Cliente
1. Haz click en "Login Cliente"
2. Intenta loguear con credenciales de prueba
3. Verifica en Network que la petición va a /api/Customer/login
4. Si funciona, debería redireccionar a la cuenta

### Login de Empleado
1. Si puedes acceder, haz click en "Login Personal"
2. Intenta loguear con credenciales de empleado
3. Verifica en Network que la petición va a /api/Auth/login

## 5. Verificación de Red (Network Tab)

En F12, ve a "Network":

1. Recarga la página
2. Busca requests a tu API:
   - Debería ver requests a `https://gestaurante-back.orkestr.run/api/...`
   - Status: 200, 400, 401 (todo menos 0 está bien)
   - Status 0 = Error de red o CORS bloqueado

### Headers Importantes
Verifica que los requests incluyen:
- `Authorization: Bearer <token>` (después de login)
- `Content-Type: application/json`
- `Origin: https://gestaurante-front.orkestr.run` (en producción)

## 6. Testing Automatizado

```bash
# Ejecutar tests unitarios
npm run test

# Tests sin watch
npm run test:run

# Lint
npm run lint
```

## 7. Checklist de Pre-Deploy

- [ ] `npm run build` se ejecuta sin errores
- [ ] No hay errores rojos en la consola (F12)
- [ ] Todas las rutas principales cargan
- [ ] Las peticiones al API retornan 200 (o 401 si no autenticado)
- [ ] Las imágenes cargan correctamente
- [ ] Los formularios responden
- [ ] El localStorage funciona (abre DevTools > Application > LocalStorage)

## 8. Simular Orkestr Localmente

Usa docker-compose para simular el entorno de producción:

```bash
# Construir
docker-compose build

# Ejecutar
docker-compose up

# Acceder a
http://localhost:3000
```

Para simular Orkestr más fielmente:
```bash
docker build -t gestaurante-front:prod .
docker run -p 3000:3000 \
  -e VITE_API_HOST=https://gestaurante-back.orkestr.run \
  -e VITE_CLOUDINARY_CLOUD_NAME=dfhtelvmc \
  gestaurante-front:prod
```

## 9. Verificar Build de Producción

```bash
npm run build
npm run preview
```

Abre http://localhost:4173

**Importante**: El archivo `dist/` es lo que se sube a Orkestr.

## 🆘 Problemas Comunes

### "Cannot GET /"
- **Problema**: El servidor no sirve index.html correctamente
- **Solución**: Verifica que Dockerfile usa `serve -s dist`

### "Cannot fetch API"
- **Problema**: VITE_API_HOST incorrecto o backend offline
- **Solución**: Verifica la URL en .env y que el backend está online

### "Images not loading"
- **Problema**: Cloudinary cloud name incorrecto
- **Solución**: Verifica VITE_CLOUDINARY_CLOUD_NAME

### "CORS Error"
- **Problema**: Backend no permite requests del frontend
- **Solución**: Configura CORS en el backend para la URL del frontend

## 📊 Monitoreo

Herramientas útiles:

1. **DevTools (F12)**
   - Console: Errores y logs
   - Network: Peticiones HTTP
   - Application: Storage, Cookies

2. **Network Monitor**
   ```bash
   # En terminal, monitorear tráfico (necesita curl)
   watch -n 1 'curl -s https://gestaurante-back.orkestr.run/health'
   ```

3. **Logs de Docker**
   ```bash
   docker logs -f gestaurante-front-local
   ```

## ✅ ¿Listo para Orkestr?

Si todo funciona localmente, está listo para desplegar:

1. Push a GitHub
2. Ve a Orkestr
3. Crea nuevo deployment
4. ¡Listo!

Para más detalles, lee [DEPLOYMENT_CHECKLIST.md](./DEPLOYMENT_CHECKLIST.md)
