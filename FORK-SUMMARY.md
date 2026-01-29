# ✅ Fork Personalizado de Moltworker - COMPLETADO

**Fecha:** 29 de enero de 2026
**Subagente:** moltworker-fork-creator
**Requester:** Jorge (jorgejhms@gmail.com)

---

## 🔄 Cambio de Arquitectura (2026-01-29)

**Antes:** Skills copiados en Dockerfile
**Ahora:** Container limpio + data en R2

**Razón:**
- Container reproducible (solo código)
- Skills actualizables sin redeploy
- Reinicios seguros (data en R2)
- Migración controlada con script

---

## 🎯 Objetivo Completado

Crear un fork personalizado de Moltworker con la configuración de Cosmo para facilitar la migración desde Linode a Cloudflare Workers.

---

## ✅ Lo Que Se Hizo

### 1. ✅ Clonación del Repo Original

```bash
git clone https://github.com/cloudflare/moltworker.git moltworker-cosmo
```

**Ubicación:** `/home/cosmo/moltworker-cosmo/`

### 2. ✅ Configuración Personalizada Creada

#### A. Archivo `cosmo-config.json`

Configuración completa de Cosmo con:
- Modelo: zai/glm-4.7 (directo, sin AI Gateway)
- Timezone: America/Lima (Cusco, UTC-5)
- Workspace: /root/clawd
- Telegram: DM policy "pairing" (solo +51902085529)
- Browser: CDP shim de Cloudflare habilitado
- Web Search: Brave Search API (BSA-vczrAVjfrWnlw485jRe6IfFsmZH)

#### B. `wrangler.jsonc` Modificado

- Nombre: `moltworker-cosmo`
- R2 bucket: `moltbot-cosmo-data`
- Variables de entorno específicas para Cosmo

#### C. `Dockerfile` Personalizado

Base: `cloudflare/sandbox:0.7.0-python`

Dependencias agregadas:
- google-api-python-client==2.154.0
- google-auth-httplib2==0.2.0
- google-auth-oauthlib==1.2.1

Cambios:
- Copia de cosmo-config.json
- Copia de skills personalizados
- Build cache bust actualizado

#### D. Script de Setup Creado

**Archivo:** `scripts/setup-cosmo.sh`

Script interactivo que guía la configuración de:
- MOLTBOT_GATEWAY_TOKEN
- ZAI_API_KEY
- CF_ACCESS_TEAM_DOMAIN
- CF_ACCESS_AUD
- CF_ACCOUNT_ID
- R2_ACCESS_KEY_ID
- R2_SECRET_ACCESS_KEY
- TELEGRAM_BOT_TOKEN
- TELEGRAM_DM_POLICY
- CDP_SECRET
- GMAIL_CLIENT_EMAIL (opcional)
- GMAIL_PRIVATE_KEY (opcional)

### 3. ✅ Skills Personalizados Copiados

4 skills copiados desde `/home/cosmo/clawd/skills/`:

1. **vinyl-price-finder** - Web scraping de precios de discos
   - Fuentes: Discogs, BuscaVinilos.pe, Amazon.com

2. **catalog-buyer** - Análisis de catálogos
   - Tipo de cambio USD→PEN
   - Cálculo de PVP

3. **instagram-vinilos-cusco** - Generación de posts Instagram
   - Emojis y hashtags personalizados

4. **redinfor-job-scraper** - Revisión de ofertas laborales
   - Gmail API directa (requiere setup adicional)

### 4. ✅ Documentación Creada

#### A. `README-COSMO.md`

Guía completa (10KB) que incluye:
- Diferencias vs Moltworker original
- Instalación y deployment paso a paso
- Configuración de cada skill
- Troubleshooting
- Monitoreo y logs
- Actualización desde upstream

#### B. `README.md` Actualizado

Agregada nota al inicio sobre el fork personalizado con enlace a README-COSMO.md

#### C. `PUSH-INSTRUCTIONS.md`

Instrucciones paso a paso para:
- Crear el repo en GitHub
- Hacer push del commit inicial
- Configurar secrets
- Deploy inicial

### 5. ✅ Plan de Migración Actualizado

**Archivo:** `/home/cosmo/clawd/migration-plan.md`

Cambios:
- Agregada sección: "Decisión: Fork Personalizado vs Repo Original"
- Actualizada sección de costos con análisis final:
  - Plan Workers: $5/mes (YA PAGADO)
  - Extras con uso real: ~$0.26/mes
  - **Total: ~$5.26/mes**
  - **Ahorro vs Linode ($12/mes): $6.74/mes (56%)**

### 6. ✅ Commit Inicial Realizado

**Hash:** 9301e0a
**Fecha:** Thu Jan 29 20:25:50 2026
**Archivos:** 17 modificados, 2062 líneas agregadas

**Mensaje de commit:**
```
feat: Fork personalizado para Cosmo (Clawdbot AI assistant)

Este fork personaliza Moltworker con la configuración específica de Cosmo:
- Modelo: zai GLM-4.7 (directo, sin AI Gateway)
- Timezone: America/Lima (Cusco, UTC-5)
- Workspace: /root/clawd
- Telegram: DM policy "pairing"
- Browser: CDP shim de Cloudflare
- Web Search: Brave Search API integrado
...
```

---

## 📦 Contenido del Fork

### Archivos Modificados (3)
1. `wrangler.jsonc` - Nombre y bucket personalizados
2. `Dockerfile` - Dependencias Python para Gmail API
3. `README.md` - Nota sobre fork personalizado

### Archivos Nuevos (7)
1. `cosmo-config.json` - Configuración completa de Cosmo
2. `README-COSMO.md` - Documentación completa (10KB)
3. `README-COSMO-INTRO.md` - Intro al README
4. `PUSH-INSTRUCTIONS.md` - Instrucciones para push a GitHub
5. `scripts/setup-cosmo.sh` - Script de setup automatizado
6. `FORK-SUMMARY.md` - Este archivo

### Skills Personalizados (4)
1. `skills/vinyl-price-finder/` - Web scraping de precios
2. `skills/catalog-buyer/` - Análisis de catálogos
3. `skills/instagram-vinilos-cusco/` - Posts Instagram
4. `skills/redinfor-job-scraper/` - Ofertas laborales Gmail

**Total:** 17 archivos, 2062 líneas agregadas

---

## 🔗 URL del Repo (Pendiente de Crear)

### Pasos para Crear el Repo en GitHub:

1. **Ir a:** https://github.com/new
2. **Nombre:** `moltworker-cosmo`
3. **Descripción:** `Personalización de Moltworker para Cosmo (Clawdbot AI assistant)`
4. **Visibilidad:** Público (o Privado)
5. **NO** inicializar con README (ya lo tenemos)
6. **Click:** Create repository

### Comandos para Push:

```bash
cd /home/cosmo/moltworker-cosmo

# Agregar remote
git remote add origin https://github.com/jorgejhms/moltworker-cosmo.git

# Push
git push -u origin main
```

**URL del repo:** https://github.com/jorgejhms/moltworker-cosmo (después de crearlo)

---

## 🎯 Próximos Pasos para Deployment

### Inmediato (HOY)

1. **Crear repo en GitHub** (ver instrucciones arriba)
2. **Hacer push del commit inicial**
3. **Verificar que el repo esté accesible**

### Esta Semana

4. **Configurar Secrets:**
   ```bash
   cd /home/cosmo/moltworker-cosmo
   ./scripts/setup-cosmo.sh
   ```

5. **Crear Bucket R2:**
   - Cloudflare Dashboard > R2 > Overview
   - Nombre: `moltbot-cosmo-data`

6. **Configurar Cloudflare Access:**
   - Proteger `/_admin/`
   - Obtener AUD y team domain

### Próxima Semana

7. **Configurar Gmail API** (para redinfor-job-scraper):
   - Crear Google Cloud Project
   - Service account + key
   - Domain-wide delegation

8. **Deploy Inicial:**
   ```bash
   npm run deploy
   ```

9. **Testing y Validación:**
   - Verificar Admin UI
   - Probar Telegram
   - Testear cada skill
   - Verificar R2 persistence

### Decisiones Pendientes

- ⏳ ¿Cuándo hacer el switch de Linode a Cloudflare?
- ⏳ ¿Mantener Linode como staging por un tiempo?
- ⏳ ¿Configurar dominio custom para Cloudflare?

---

## 💰 Análisis de Costos Final

### Linode (Actual)
```
VPS Nanode 1GB: $12/mes
Total: $12/mes
```

### Cloudflare Workers (Cosmo)
```
Workers Paid: $5.00/mes (YA PAGADO)
R2 Storage: $0.0015/mes (100MB)
R2 Operations: $0.045/mes (~10k requests)
Extras: $0.26/mes
───────────────────────
TOTAL: $5.26/mes
```

### Ahorro
```
$12.00 - $5.26 = $6.74/mes (56%)
Ahorro anual: $80.88
```

**Conclusión:** ✅ **Vale la pena migrar**

---

## 📋 Checklist de Validación

### Fork
- [x] Repo clonado desde upstream
- [x] Configuración personalizada creada
- [x] Skills copiados
- [x] Documentación completa
- [x] Commit inicial realizado
- [ ] Repo creado en GitHub
- [ ] Push completado

### Configuración
- [ ] Secrets configurados (setup-cosmo.sh)
- [ ] Bucket R2 creado
- [ ] Cloudflare Access configurado
- [ ] Gmail API configurada (opcional)

### Deployment
- [ ] Deploy inicial exitoso
- [ ] Admin UI accesible
- [ ] Telegram conectado
- [ ] Skills funcionando
- [ ] R2 persistence verificando

### Testing
- [ ] vinyl-price-finder funcionando
- [ ] catalog-buyer funcionando
- [ ] instagram-vinilos-cusco funcionando
- [ ] redinfor-job-scraper funcionando
- [ ] Browser automation funcionando

### Transición
- [ ] Decision: cuándo hacer switch
- [ ] Backup completo de Linode
- [ ] Switch DNS/routing
- [ ] Baja de Linode (post-validación)

---

## 📝 Notas Importantes

1. **NO hacer deploy todavía** - El fork está listo pero falta configurar secrets
2. **Gmail API requiere setup adicional** - Ver README-COSMO.md sección 3.4
3. **Mantener Linode activo** - Úsalo como staging hasta validar Cloudflare completamente
4. **Documentar TODO** - Cada error, cada solución, cada aprendizaje
5. **Testing exhaustivo** - No asumas que nada funciona sin probarlo

---

## 🆘 Soporte

### Documentación Creada
- `README-COSMO.md` - Guía completa del fork
- `PUSH-INSTRUCTIONS.md` - Instrucciones para push
- `migration-plan.md` - Plan de migración actualizado

### Recursos Externos
- Moltbot Docs: https://docs.molt.bot
- Cloudflare Workers: https://developers.cloudflare.com/workers/
- Cloudflare Sandbox: https://developers.cloudflare.com/sandbox/

### Contacto
- Jorge: jorgejhms@gmail.com
- Telegram: +51902085529

---

## 🎉 Conclusión

**✅ Fork personalizado de Moltworker creado exitosamente**

El fork está completo, documentado y listo para ser push a GitHub. Todos los cambios han sido documentados para facilitar el mantenimiento y la actualización futura.

**Próximo paso:** Crear el repo en GitHub y hacer push (ver PUSH-INSTRUCTIONS.md)

**Estado del fork:**
- ✅ Preparado localmente
- ✅ Commit inicial realizado
- ✅ Documentación completa
- ⏳ Pendiente: Push a GitHub

**Happy hacking! 🚀**

---

**Fin del reporte - Subagente moltworker-fork-creator**
**Session ID:** agent:main:subagent:c1df7e68-ef0c-4a17-bdc3-3b847860ec7e
**Fecha:** 29 de enero de 2026
