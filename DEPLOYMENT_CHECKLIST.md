# 📋 Checklist de Despliegue en Orkestr

## ✅ Configuración Local (ya completada)

- [x] **Dockerfile** creado - Build multi-etapa con Node
- [x] **.dockerignore** creado - Excluye archivos innecesarios
- [x] **.env.production** creado - Variables para producción
- [x] **.env** actualizado - Apunta a Orkestr
- [x] **vite.config.js** actualizado - Configuración optimizada
- [x] **docker-compose.yml** creado - Para testing local
- [x] **DEPLOYMENT.md** creado - Guía completa
- [x] **deploy.sh** creado - Script de despliegue
- [x] **verify-deployment.sh** creado - Script de verificación

## 🚀 Pasos para Desplegar en Orkestr

### Paso 1: Preparar el Repositorio
```bash
cd gestaurante-front
git add .
git commit -m "chore: add deployment configuration for Orkestr"
git push origin main
```

### Paso 2: Acceder a Orkestr
1. Ve a https://app.orkestr.run (o tu instancia de Orkestr)
2. Inicia sesión con tus credenciales
3. Crea un nuevo proyecto o usa uno existente

### Paso 3: Crear un Nuevo Despliegue

**Opción A: Desde GitHub (Recomendado)**
1. Click en "New Deployment" o "New App"
2. Selecciona "GitHub" como fuente
3. Conecta el repositorio (gestaurante-front)
4. Rama: `main`
5. Dockerfile: `./Dockerfile`
6. Click en "Next"

**Opción B: Desde Docker Image**
1. Click en "New Deployment"
2. Selecciona "Docker Image"
3. Imagen: `your-registry/gestaurante-front:latest`

### Paso 4: Configurar Variables de Entorno

Añade estas variables de entorno en la sección de "Environment":

```
VITE_API_HOST=https://gestaurante-back.orkestr.run
VITE_CLOUDINARY_CLOUD_NAME=dfhtelvmc
```

⚠️ **Importante**: Asegúrate de que estas variables se establecen en el contenedor antes de que Vite haga el build.

### Paso 5: Configurar Red y Dominio

- **Puerto interno**: 3000
- **Puerto externo**: 80 (HTTP) o 443 (HTTPS)
- **Dominio**: `gestaurante-front.orkestr.run`
- **HTTPS**: Activado (Orkestr proporciona certificados automáticos)

### Paso 6: Recursos

- **CPU**: 0.5-1 vCPU (suficiente para frontend)
- **Memoria**: 512 MB - 1 GB
- **Almacenamiento**: No necesario (stateless)

### Paso 7: Deploy

1. Revisa la configuración
2. Click en "Deploy" o "Create Deployment"
3. Espera a que se complete (3-5 minutos)

## ✨ Después del Despliegue

### Verificar que está Funcionando

#### Online
1. Abre https://gestaurante-front.orkestr.run en tu navegador
2. Comprueba que carga la página
3. Abre la consola (F12) para verificar que no hay errores

#### Desde Terminal (requiere curl)
```bash
./verify-deployment.sh https://gestaurante-front.orkestr.run https://gestaurante-back.orkestr.run
```

### Checklist Funcional

- [ ] La página home se carga
- [ ] El menú de navegación funciona
- [ ] Puedes ver el catálogo de platos
- [ ] Puedes hacer login como cliente
- [ ] Puedes ver tu cuenta
- [ ] Las imágenes cargan correctamente
- [ ] No hay errores en la consola (F12)
- [ ] Las peticiones al API van a https://gestaurante-back.orkestr.run

## 🔧 Troubleshooting

### Error 404 - Página no encontrada
**Solución**: Asegúrate de que el Dockerfile está copiando correctamente el dist y que serve está configurado.

### Error "Cannot connect to API"
**Solución**: 
- Verifica que `VITE_API_HOST` está correcto
- Comprueba que el backend está online
- Revisa la configuración de CORS en el backend

### Imágenes no cargan
**Solución**:
- Comprueba que `VITE_CLOUDINARY_CLOUD_NAME` es correcto
- Verifica que las imágenes están subidas a Cloudinary

### Build tarda demasiado
**Solución**: Los builds pueden tardar 5-10 minutos la primera vez. Es normal.

## 📊 Monitoreo Continuado

En la UI de Orkestr puedes ver:
- **Logs en tiempo real** - Para diagnosticar problemas
- **Métricas** - CPU, Memoria, Red
- **Health checks** - Estado del servicio
- **Historial de deploys** - Anteriores versiones

## 🔄 Actualizar la Aplicación

Cuando hagas cambios:

1. Push a tu rama `main`:
   ```bash
   git add .
   git commit -m "feat: description"
   git push origin main
   ```

2. Orkestr detectará el cambio automáticamente (si tienes auto-deploy configurado)

3. O manualmente:
   - Ve a tu deployment en Orkestr
   - Click en "Redeploy" o "New Build"

## 📝 Notas Importantes

1. **Variables de Entorno**: En Orkestr, asegúrate de que se establecen ANTES del build de Vite
2. **Certificados HTTPS**: Orkestr los maneja automáticamente
3. **Estático**: El frontend es totalmente estático después del build
4. **CORS**: Si necesitas ajustes, será en el backend

## 🆘 Soporte

Si algo no funciona:

1. Revisa los logs en Orkestr
2. Abre la consola del navegador (F12)
3. Comprueba que el backend está online
4. Lee [DEPLOYMENT.md](./DEPLOYMENT.md) para más detalles

## 🎯 Próximos Pasos

1. ✅ Revisa el checklist anterior
2. ✅ Sigue los pasos 1-7 de "Pasos para Desplegar"
3. ✅ Verifica que funciona correctamente
4. ✅ Configura auto-deploy en Orkestr si es posible
