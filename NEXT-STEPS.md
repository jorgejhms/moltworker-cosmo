# 🚀 SIGUIENTE PASO - Crear Repo en GitHub

## Instrucciones Rápidas

### 1. Crear el Repo (5 minutos)

1. Ir a: **https://github.com/new**
2. Repository name: **moltworker-cosmo**
3. Description: **Personalización de Moltworker para Cosmo (Clawdbot AI assistant)**
4. Public ✅
5. **❌ NO** agregar README, .gitignore o license (ya los tenemos)
6. Click: **Create repository**

### 2. Push el Commit (2 minutos)

```bash
cd /home/cosmo/moltworker-cosmo

# Agregar el remote
git remote add origin https://github.com/jorgejhms/moltworker-cosmo.git

# Push
git push -u origin main
```

### 3. Verificar (1 minuto)

Ir a: **https://github.com/jorgejhms/moltworker-cosmo**

Deberías ver:
- ✅ 18 archivos modificados
- ✅ README-COSMO.md visible
- ✅ skills/ con 4 skills
- ✅ commit inicial: "feat: Fork personalizado para Cosmo"

---

## ✅ ¿Qué sigue después del push?

### Paso 4: Deploy Inicial con Container Limpio (10 minutos)

```bash
cd /home/cosmo/moltworker-cosmo
npm run deploy
```

**Importante:** El primer deploy será con un container VACÍO (solo código + dependencias).

### Paso 5: Migrar Data desde Linode a R2 (5 minutos)

```bash
# En Linode, ejecutar el script de migración
cd /home/cosmo/moltworker-cosmo
./scripts/migrate-from-linode.sh
```

**Variables de entorno necesarias:**
- `R2_ACCESS_KEY_ID`
- `R2_SECRET_ACCESS_KEY`
- `CF_ACCOUNT_ID`

### Paso 6: Reiniciar Gateway desde Admin UI (1 minuto)

1. Ir a: https://moltworker-cosmo.workers.dev/_admin/
2. Click en "Restart Gateway"
3. El container restaurará data desde R2
4. Cosmo estará operativo con toda tu data

### Paso 7: Configurar Secrets Restantes (30 minutos)

```bash
cd /home/cosmo/moltworker-cosmo
./scripts/setup-cosmo.sh
```

El script te guiará para configurar:
- ZAI_API_KEY (z.ai para GLM-4.7)
- TELEGRAM_BOT_TOKEN
- MOLTBOT_GATEWAY_TOKEN
- CF_ACCESS_TEAM_DOMAIN
- CF_ACCESS_AUD
- R2_ACCESS_KEY_ID
- R2_SECRET_ACCESS_KEY
- CDP_SECRET
- GMAIL_CLIENT_EMAIL (opcional)
- GMAIL_PRIVATE_KEY (opcional)

### Paso 5: Crear Bucket R2 (5 minutos)

1. Cloudflare Dashboard > R2 > Overview
2. Click "Create bucket"
3. Nombre: **moltbot-cosmo-data**
4. Crear

### Paso 6: Configurar Cloudflare Access (10 minutes)

1. Workers & Pages > moltworker-cosmo > Settings
2. Domains & Routes > workers.dev > (...)> Enable Cloudflare Access
3. Manage Cloudflare Access > Add policy
4. Copy Application Audience (AUD)

### Paso 7: Deploy (10 minutos - primera vez toma más)

```bash
npm run deploy
```

### Paso 8: Testing (30 minutos)

1. Admin UI: https://moltworker-cosmo.workers.dev/_admin/
2. Control UI: https://moltworker-cosmo.workers.dev/?token=TU_GATEWAY_TOKEN
3. Enviar mensaje a Telegram
4. Verificar cada skill

---

## 📊 Costos

- **Workers Paid:** $5/mes (YA PAGADO)
- **Extras:** ~$0.26/mes
- **Total:** ~$5.26/mes
- **Ahorro vs Linode:** $6.74/mes (56%)

---

## 📞 ¿Necesitas Ayuda?

Ver documentación:
- **FORK-SUMMARY.md** - Resumen detallado completo
- **README-COSMO.md** - Guía completa del fork
- **migration-plan.md** - Plan de migración actualizado

---

**¡Todo listo! Solo falta crear el repo y hacer push. 🚀**
