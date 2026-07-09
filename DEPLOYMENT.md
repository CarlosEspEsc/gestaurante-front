# Despliegue de gestaurante-front en Orkestr

## 📋 Prerrequisitos

1. Tener Docker instalado
2. Acceso a Orkestr (orkestr.run)
3. El backend desplegado en: https://gestaurante-back.orkestr.run/

## 🚀 Pasos de Despliegue

### 1. Preparar el Repositorio

Asegúrate de que los siguientes archivos están en la raíz del proyecto:
- ✅ `Dockerfile` - Construcción multi-etapa de la aplicación
- ✅ `.dockerignore` - Archivos a excluir en la imagen Docker
- ✅ `.env.production` - Variables de entorno para producción
- ✅ `package.json` - Dependencias y scripts

### 2. Configurar Variables de Entorno

El archivo `.env` ya está configurado con:
```
VITE_API_HOST=https://gestaurante-back.orkestr.run
VITE_CLOUDINARY_CLOUD_NAME=dfhtelvmc
```

**Importante**: En Orkestr, si necesitas override estas variables, úsalas en las variables de entorno del contenedor.

### 3. Construir la Imagen Docker Localmente (Opcional)

```bash
docker build -t gestaurante-front:latest .
```

### 4. Desplegar en Orkestr

**Opción A: Usando la UI de Orkestr**

1. Dirígete a https://app.orkestr.run (o tu instancia de Orkestr)
2. Crea un nuevo proyecto o usa uno existente
3. Selecciona "Deploy from GitHub" o "Deploy from Docker Image"
4. Si es desde GitHub:
   - Conecta tu repositorio
   - Branch: `main` (o la que uses)
   - Dockerfile path: `./Dockerfile`
5. Configura las variables de entorno:
   ```
   VITE_API_HOST=https://gestaurante-back.orkestr.run
   VITE_CLOUDINARY_CLOUD_NAME=dfhtelvmc
   ```
6. Puerto: `3000`
7. Dominio: `gestaurante-front.orkestr.run` (o el que prefieras)
8. Deploy

**Opción B: Usando CLI de Orkestr**

```bash
# Si tienes CLI instalado
orkestr deploy --dockerfile ./Dockerfile --env VITE_API_HOST=https://gestaurante-back.orkestr.run
```

### 5. Verificar el Despliegue

Accede a: https://gestaurante-front.orkestr.run

**Checklist de funcionalidad:**
- [ ] La página carga correctamente
- [ ] Los formularios funcionan
- [ ] Las imágenes se cargan desde Cloudinary
- [ ] Puedes loguarte como cliente
- [ ] Puedes ver el catálogo de platos
- [ ] Las peticiones al API se envían correctamente

## 🔍 Troubleshooting

### Error: "Failed to fetch" en la consola

**Causa**: El frontend no puede conectar con el backend.

**Solución**:
- Verifica que `VITE_API_HOST=https://gestaurante-back.orkestr.run` está configurado
- Comprueba que el backend está online: https://gestaurante-back.orkestr.run/health
- Revisa la consola del navegador (F12) para ver el error exacto

### Error: CORS

**Causa**: El backend rechaza peticiones del frontend.

**Solución**:
- En el backend, asegúrate de que CORS está configurado para permitir `https://gestaurante-front.orkestr.run`
- En `Program.cs` del backend, verifica la configuración de CORS

### Error: Imágenes no cargan

**Causa**: Cloudinary no está configurado o la API key es inválida.

**Solución**:
- Verifica que `VITE_CLOUDINARY_CLOUD_NAME=dfhtelvmc` es correcto
- Revisa la consola del navegador para ver el error de Cloudinary

## 🔄 Actualizar la Aplicación

Para hacer un nuevo deploy después de cambios:

1. Push a tu rama (main o development)
2. Orkestr detectará el cambio automáticamente (si tienes CI/CD configurado)
3. O manualmente triggerea un nuevo build en la UI de Orkestr

## 📊 Monitoreo

En Orkestr puedes ver:
- Logs en tiempo real
- Consumo de recursos (CPU, memoria)
- Historial de deploys
- Métricas de salud

## 🔐 Seguridad

- ✅ Las URLs usan HTTPS
- ✅ Los tokens JWT se almacenan en localStorage
- ✅ Las peticiones al API incluyen el token en el header Authorization

## 📝 Notas Importantes

1. El frontend se sirve con `serve` en puerto 3000
2. Todas las peticiones al API usan la URL configurada en `VITE_API_HOST`
3. El build es de dos etapas: Node para compilar, y un contenedor más pequeño para servir
4. El archivo `.dockerignore` excluye node_modules, dist y otros directorios innecesarios

## 🆘 Soporte

Si necesitas ayuda:
- Revisa los logs en Orkestr
- Abre la consola del navegador (F12) para ver errores del frontend
- Verifica la salud del backend: https://gestaurante-back.orkestr.run/health
