# Moltworker Cosmo - Fork Personalizado

**Versión:** 1.0-cosmo
**Fecha:** 29 de enero de 2026
**Autor:** Jorge (jorgejhms@gmail.com)
**Fork de:** [cloudflare/moltworker](https://github.com/cloudflare/moltworker)

---

## 🎯 ¿Qué es Cosmo?

Cosmo es un asistente de IA personalizado basado en Clawdbot/Moltbot, optimizado para las necesidades específicas de Jorge:

- **Business:** Análisis de precios de discos de vinilo
- **Job Search:** Monitoreo de oportunidades laborales via Gmail
- **Social Media:** Generación de posts para Instagram
- **Catalog Management:** Análisis de compras de catálogo

Este fork personaliza Moltworker con la configuración, skills y ajustes específicos para Cosmo.

---

## Arquitectura Limpia (Container + R2)

### Diseño
- **Container (Inmutable):** Solo código + dependencias
- **R2 (Persistente):** TODA la data (skills, memoria, config)

### Flujo de Migración

1. **Deploy inicial:** Container vacío (solo Clawdbot)
2. **Migración:** Ejecutar `scripts/migrate-from-linode.sh` en Linode
3. **Restaurar:** Reiniciar container desde Admin UI
4. **Operativo:** Cosmo con data de R2

### Estructura en R2
```
s3://moltbot-cosmo-data/
├── skills/                    # Tus skills personalizados
├── memory/                    # Memoria diaria
├── MEMORY.md                  # Memoria a largo plazo
├── clawdbot/                  # Configuración
└── .migration-complete        # Timestamp de migración
```

### Ventajas
- ✅ Container reproducible (solo código)
- ✅ Skills actualizables sin redeploy
- ✅ Reinicios seguros (data en R2)
- ✅ Migración controlada con script

---

## 🔄 Diferencias vs Moltworker Original

### Configuración Personalizada

| Aspecto | Moltworker Original | Moltworker Cosmo |
|---------|-------------------|------------------|
| **Nombre** | `moltbot-sandbox` | `moltworker-cosmo` |
| **Modelo IA** | Anthropic (claude-3-5-sonnet) | **z.ai GLM-4.7** ( directo, sin AI Gateway) |
| **Timezone** | UTC | **America/Lima** (Cusco, UTC-5) |
| **Workspace** | /root/moltbot | **/root/clawd** |
| **Telegram DM Policy** | Varios | **"pairing"** (solo +51902085529) |
| **Browser** | Playwright completo | **CDP shim** (Cloudflare Browser) |
| **Web Search** | (configuración default) | **Brave Search API** |
| **R2 Bucket** | `moltbot-data` | **`moltbot-cosmo-data`** |

### Skills Personalizados Incluidos

Este fork incluye 4 skills personalizados no presentes en Moltworker original:

#### 1. **vinyl-price-finder** 🎸
- **Función:** Web scraping de precios de discos de vinilo
- **Fuentes:** Discogs, BuscaVinilos.pe, Amazon.com
- **Uso:** `"Busca precios de [álbum] de [artista]"`

#### 2. **catalog-buyer** 📊
- **Función:** Análisis de compras de catálogo de vinilos
- **Features:** Tipo de cambio USD→PEN, cálculo de PVP
- **Uso:** `"Analiza este catálogo: [lista de discos]"`

#### 3. **instagram-vinilos-cusco** 📸
- **Función:** Generación de posts para Instagram
- **Formato:** Emojis, hashtags, descripciones atractivas
- **Uso:** `"Genera un post para [álbum] de [artista]"`

#### 4. **redinfor-job-scraper** 💼 ⚠️ **CRÍTICO**
- **Función:** Revisión de oportunidades laborales via Gmail
- **Solución:** Gmail API directa (sin gog CLI)
- **Uso:** `"Revisa mis correos de redinfor de los últimos [X] días"`

### Dependencias Adicionales

Este Dockerfile incluye paquetes Python adicionales no presentes en Moltworker original:

```dockerfile
# Para Gmail API directa (redinfor-job-scraper)
google-api-python-client==2.154.0
google-auth-httplib2==0.2.0
google-auth-oauthlib==1.2.1
```

---

## 🚀 Instalación y Deployment

### Requisitos Previos

1. **Cloudflare Workers Paid plan** ($5/mes) - OBLIGATORIO
2. **Node.js 18+** y **npm**
3. **wrangler CLI** (`npm install -g wrangler`)
4. **Credenciales:**
   - z.ai API key (GLM-4.7)
   - Telegram bot token
   - Cloudflare Account ID
   - Google Cloud Project (para Gmail API)

### Paso 1: Clonar el Fork

```bash
git clone https://github.com/jorgejhms/moltworker-cosmo.git
cd moltworker-cosmo
```

### Paso 2: Instalar Dependencias

```bash
npm install
```

### Paso 3: Configurar Secrets

Usa el script de setup automatizado:

```bash
./scripts/setup-cosmo.sh
```

El script te guiará para configurar:
- ✅ MOLTBOT_GATEWAY_TOKEN
- ✅ ZAI_API_KEY (z.ai para GLM-4.7)
- ✅ CF_ACCESS_TEAM_DOMAIN
- ✅ CF_ACCESS_AUD
- ✅ CF_ACCOUNT_ID
- ✅ R2_ACCESS_KEY_ID
- ✅ R2_SECRET_ACCESS_KEY
- ✅ TELEGRAM_BOT_TOKEN
- ✅ CDP_SECRET
- ⚠️ GMAIL_CLIENT_EMAIL (opcional, para redinfor-job-scraper)
- ⚠️ GMAIL_PRIVATE_KEY (opcional, para redinfor-job-scraper)

### Paso 4: Crear Bucket R2

```bash
# En Cloudflare Dashboard, ir a R2 > Overview
# Click "Create bucket"
# Nombre: moltbot-cosmo-data
```

### Paso 5: Deploy

```bash
npm run deploy
```

El deploy tomará varios minutos la primera vez (build del container).

---

## 🔧 Configuración de Skills

### vinyl-price-finder

**Estado:** ✅ Compatible con CDP shim

**Nota:** El CDP shim de Cloudflare Browser es más limitado que Playwright completo. Verifica que las fuentes (Discogs, BuscaVinilos.pe, Amazon) funcionan correctamente.

**Testing:**
```
"Busca precios de Abbey Road de The Beatles"
```

### catalog-buyer

**Estado:** ✅ Compatible (sin dependencias Python)

**Cambio:** Migrado de script Python a API directa de tipo de cambio.

**Testing:**
```
"Analiza este catálogo:
- Abbey Road, The Beatles, $25
- Dark Side of the Moon, Pink Floyd, $18"
```

### instagram-vinilos-cusco

**Estado:** ✅ Compatible

**Nota:** No requiere scripts adicionales. Claude genera posts directamente siguiendo el formato en SKILL.md.

**Testing:**
```
"Genera un post para Dark Side of the Moon de Pink Floyd"
```

### redinfor-job-scraper ⚠️

**Estado:** ⚠️ Requiere configuración adicional de Gmail API

**Solución:** Gmail API directa usando googleapis (instalado en Dockerfile).

**Configuración:**

1. **Crear Google Cloud Project:**
   ```
   https://console.cloud.google.com/
   Crear proyecto: "moltbot-cosmo-gmail"
   ```

2. **Habilitar Gmail API:**
   ```
   APIs & Services > Library
   Buscar "Gmail API" > Enable
   ```

3. **Crear Service Account:**
   ```
   IAM & Admin > Service Accounts
   Create Service Account
   Name: "moltbot-cosmo-gmail"
   Role: "Gmail API User"
   ```

4. **Crear Key JSON:**
   ```
   Service Account > Keys > Add Key > Create JSON
   Download JSON
   ```

5. **Configurar Domain-Wide Delegation:**
   ```
   Habilitar "Enable G Suite Domain-wide Delegation"
   Copiar "Client ID"
   Ir a Google Admin Console
   Security > API Controls > Domain-wide delegation
   Add client ID
   Scope: https://www.googleapis.com/auth/gmail.readonly
   ```

6. **Extraer credenciales del JSON:**
   ```json
   {
     "client_email": "moltbot-cosmo@project-id.iam.gserviceaccount.com",
     "private_key": "-----BEGIN PRIVATE KEY-----\n..."
   }
   ```

7. **Configurar secrets:**
   ```bash
   wrangler secret put GMAIL_CLIENT_EMAIL
   # Enter: moltbot-cosmo@project-id.iam.gserviceaccount.com

   wrangler secret put GMAIL_PRIVATE_KEY
   # Enter: el private_key completo del JSON
   ```

**Testing:**
```
"Revisa mis correos de redinfor de los últimos 3 días"
```

---

## 💰 Costos

### Plan Actual (Linode)
```
VPS Linode: $12/mes
Total: ~$12/mes
```

### Moltworker Cosmo (Cloudflare Workers)
```
Workers Paid: $5/mes (YA PAGADO por Jorge)
R2 Storage: ~100MB × $0.015/GB = $0.0015/mes
R2 Operations: ~10k requests × $4.50/million = $0.045/mes
Extra con uso real: ~$0.26/mes
Total: ~$5.26/mes
```

### Ahorro Mensual
```
$12.00 - $5.26 = $6.74/mes (56% de ahorro)
```

**Nota:** El análisis final considerando uso real de Cosmo:
- Plan Workers: $5/mes (FIJO, ya pagado)
- Extras con uso real: ~$0.26/mes
- **Total real: ~$5.26/mes**
- Ahorro vs Linode: **$6.74/mes (56%)**

---

## 📊 Monitoreo y Logs

### Ver Logs en Tiempo Real

```bash
npx wrangler tail
```

### Admin UI

```
https://moltworker-cosmo.workers.dev/_admin/
```

Requiere autenticación vía Cloudflare Access.

### Ver Secrets Configurados

```bash
npx wrangler secret list
```

### Ver un Secret Específico

```bash
npx wrangler secret get MOLTBOT_GATEWAY_TOKEN
```

---

## 🧪 Testing

### Test Básico de Conectividad

```bash
curl -I "https://moltworker-cosmo.workers.dev/?token=TU_GATEWAY_TOKEN"
```

Debe retornar `200 OK`.

### Test de Telegram

Envía un mensaje a tu bot:
```
"Hola Cosmo, ¿qué puedes hacer?"
```

Debe responder con una lista de sus habilidades.

### Test de Browser Automation

```
"Saca un screenshot de example.com"
```

Debe tomar screenshot usando CDP shim.

### Test de Web Search

```
"Busca información sobre Pink Floyd"
```

Debe usar Brave Search API.

---

## 🐛 Troubleshooting

### Problema: Cold start lento (1-2 min)

**Solución:**
- Es normal la primera vez después de inactividad
- Considera configurar `SANDBOX_SLEEP_AFTER=never` para mantener vivo

### Problema: Browser automation no funciona

**Solución:**
- Verifica que CDP_SECRET esté configurado
- Revisa logs con `wrangler tail`
- El CDP shim tiene limitaciones vs Playwright completo

### Problema: Gmail API no conecta

**Solución:**
- Verifica GMAIL_CLIENT_EMAIL y GMAIL_PRIVATE_KEY
- Asegúrate de haber habilitado domain-wide delegation
- Verifica los scopes en Google Admin Console

### Problema: Skills no responden

**Solución:**
- Verifica que los skills estén en `/root/clawd/skills/`
- Revisa logs del container
- Verifica que SKILL.md existe en cada skill

---

## 🔄 Actualizando desde Moltworker Original

Para mantener tu fork sincronizado con el upstream:

```bash
# Agregar remote original
git remote add upstream https://github.com/cloudflare/moltworker.git

# Fetch cambios
git fetch upstream

# Merge cambios (experimental, puede haber conflictos)
git merge upstream/main

# Resolver conflictos si hay
# - Mantener: cosmo-config.json
# - Mantener: Dockerfile personalizado
# - Mantener: skills/ personalizados
# - Revisar: wrangler.jsonc (posibles cambios upstream)

# Push a tu fork
git push origin main
```

---

## 📝 Notas de Mantenimiento

### Cambios Realizados en Este Fork

1. **wrangler.jsonc:**
   - Nombre: `moltworker-cosmo`
   - R2 bucket: `moltbot-cosmo-data`
   - Variables de entorno específicas

2. **Dockerfile:**
   - Base: `cloudflare/sandbox:0.7.0-python`
   - Python packages para Gmail API
   - Copia de cosmo-config.json
   - Copia de skills personalizados

3. **cosmo-config.json:**
   - Configuración completa de Cosmo
   - Modelo zai/glm-4.7
   - Timezone America/Lima
   - Skills habilitados

4. **scripts/setup-cosmo.sh:**
   - Script de setup automatizado
   - Guía paso a paso para secrets

5. **skills/:**
   - 4 skills personalizados copiados desde /home/cosmo/clawd/skills/

### Archivos NO Modificados (Mantener Upstream Compatibility)

- `src/` - Código fuente principal
- `start-moltbot.sh` - Script de inicio
- `package.json` - Dependencias Node.js
- `tsconfig.json` - Configuración TypeScript
- `vitest.config.ts` - Testing

---

## 🆘 Soporte

### Documentación Oficial
- **Moltbot:** https://molt.bot/
- **Moltbot Docs:** https://docs.molt.bot
- **Cloudflare Workers:** https://developers.cloudflare.com/workers/
- **Cloudflare Sandbox:** https://developers.cloudflare.com/sandbox/

### Issues y Bugs
Si encuentras bugs específicos de este fork:
1. Verifica primero si es un issue de Moltworker original
2. Si es específico de Cosmo, abre un issue en este repo
3. Incluye logs de `wrangler tail`

### Contacto
- **Jorge:** jorgejhms@gmail.com
- **Telegram:** +51902085529

---

## 📜 Licencia

Este fork mantiene la misma licencia que Moltworker original. Consulta el archivo LICENSE del repositorio upstream.

---

**¡Happy hacking! 🚀**

_Cosmo - Tu asistente de IA personalizado en Cloudflare Workers_
