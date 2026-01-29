# Instrucciones para Push a GitHub

## Estado Actual

✅ Fork creado y configurado localmente
✅ Commit inicial realizado (16 archivos modificados, 1964 líneas agregadas)
⏳ Pendiente: Crear repo en GitHub y hacer push

## Pasos para Push

### 1. Crear el Repo en GitHub

1. Ir a https://github.com/new
2. Nombre del repo: **moltworker-cosmo**
3. Descripción: **Personalización de Moltworker para Cosmo (Clawdbot AI assistant)**
4. Visibilidad: **Público** (o Privado si prefieres)
5. **NO** inicializar con README, .gitignore o license (ya los tenemos)
6. Click en **Create repository**

### 2. Agregar Remote y Push

```bash
# Ya estás en el directorio del fork
cd /home/cosmo/moltworker-cosmo

# Agregar el remote de tu nuevo repo
git remote add origin https://github.com/jorgejhms/moltworker-cosmo.git

# Verificar que el remote se agregó correctamente
git remote -v

# Hacer push del commit inicial
git push -u origin main
```

### 3. Verificar el Repo

Después del push, verifica en GitHub:
- https://github.com/jorgejhms/moltworker-cosmo

Deberías ver:
- ✅ Todos los archivos modificados
- ✅ README-COSMO.md visible
- ✅ skills/ con los 4 skills personalizados
- ✅ scripts/setup-cosmo.sh
- ✅ cosmo-config.json

### 4. Próximos Pasos

Una vez que el repo esté en GitHub:

1. **Configurar Secrets:**
   ```bash
   cd /home/cosmo/moltworker-cosmo
   ./scripts/setup-cosmo.sh
   ```

2. **Crear Bucket R2:**
   - Ir a Cloudflare Dashboard > R2 > Overview
   - Crear bucket: `moltbot-cosmo-data`

3. **Deploy Inicial:**
   ```bash
   npm run deploy
   ```

4. **Verificar Deploy:**
   - Admin UI: https://moltworker-cosmo.workers.dev/_admin/
   - Control UI: https://moltworker-cosmo.workers.dev/?token=TU_GATEWAY_TOKEN

## Resumen del Commit

**Hash:** 7346306
**Mensaje:** feat: Fork personalizado para Cosmo (Clawdbot AI assistant)

**Archivos modificados:**
- wrangler.jsonc (nombre personalizado, bucket R2 custom)
- Dockerfile (dependencias Python para Gmail API)
- README.md (nota sobre fork personalizado)

**Archivos nuevos:**
- cosmo-config.json (configuración completa de Cosmo)
- README-COSMO.md (documentación completa)
- scripts/setup-cosmo.sh (script de setup automatizado)
- skills/ (4 skills personalizados)

**Total:** 16 archivos, 1964 líneas agregadas

## Notas Importantes

1. **NO hacer deploy todavía** hasta configurar los secrets
2. **Gmail API requiere setup adicional** (ver README-COSMO.md)
3. **Plan Workers ($5/mes) ya está pagado** por Jorge
4. **Ahorro estimado:** $6.74/mes (56% vs Linode $12/mes)

---

**¡Fork listo para push! 🚀**
