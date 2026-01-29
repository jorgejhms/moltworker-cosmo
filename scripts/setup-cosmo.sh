#!/bin/bash
# setup-cosmo.sh - Script para configurar secrets de Moltworker Cosmo
#
# Este script configura todos los secrets necesarios para desplegar
# Moltworker con la personalización de Cosmo.

set -e

echo "🚀 Configurando Moltworker Cosmo - Fork personalizado"
echo "======================================================"
echo ""

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Función para verificar si un comando existe
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Verificar prerequisitos
echo "📋 Verificando prerequisitos..."
if ! command_exists wrangler; then
    echo -e "${RED}✗ wrangler no está instalado${NC}"
    echo "  Instala con: npm install -g wrangler"
    exit 1
fi
echo -e "${GREEN}✓${NC} wrangler encontrado"

if ! command_exists jq; then
    echo -e "${YELLOW}⚠ jq no está instalado (opcional, para JSON parsing)${NC}"
fi

# Verificar que estamos en el directorio correcto
if [ ! -f "wrangler.jsonc" ] || [ ! -f "cosmo-config.json" ]; then
    echo -e "${RED}✗ No estás en el directorio de moltworker-cosmo${NC}"
    echo "  Cambia al directorio del fork antes de ejecutar este script"
    exit 1
fi
echo -e "${GREEN}✓${NC} Directorio correcto (moltworker-cosmo)"

echo ""
echo "🔐 Configuración de Secrets"
echo "----------------------------"
echo ""

# Función para poner un secret
put_secret() {
    local secret_name=$1
    local prompt_text=$2
    local required=${3:-true}

    echo -e "${YELLOW}➤${NC} Configurando: $secret_name"
    echo "  $prompt_text"

    if [ "$required" = false ]; then
        read -p "  Presiona Enter para omitir, o escribe el valor: " secret_value
        if [ -z "$secret_value" ]; then
            echo "  ⏭ Omitido (opcional)"
            return
        fi
    else
        read -p "  Valor: " secret_value
        if [ -z "$secret_value" ]; then
            echo -e "${RED}✗ Este valor es requerido${NC}"
            exit 1
        fi
    fi

    echo "$secret_value" | wrangler secret put "$secret_name"
    echo -e "${GREEN}✓${NC} $secret_name configurado"
    echo ""
}

# 1. Gateway Token (generar nuevo si no existe)
echo "🎫 1. Gateway Token"
echo "-------------------"
echo "Este token protege el acceso al Control UI."
echo "Si no tienes uno, se generará automáticamente."
echo ""
read -p "¿Tienes un MOLTBOT_GATEWAY_TOKEN existente? (y/N): " has_token

if [ "$has_token" = "y" ] || [ "$has_token" = "Y" ]; then
    put_secret "MOLTBOT_GATEWAY_TOKEN" "Tu gateway token existente"
else
    # Generar token aleatorio
    GATEWAY_TOKEN=$(openssl rand -base64 32 | tr -d '=+/' | head -c 32)
    echo "Generando nuevo token: $GATEWAY_TOKEN"
    echo "$GATEWAY_TOKEN" | wrangler secret put MOLTBOT_GATEWAY_TOKEN
    echo ""
    echo -e "${GREEN}✓${NC} MOLTBOT_GATEWAY_TOKEN generado y configurado"
    echo ""
    echo -e "${RED}⚠ IMPORTANTE: Guarda este token en lugar seguro:${NC}"
    echo "   $GATEWAY_TOKEN"
    echo ""
    read -p "Presiona Enter para continuar..."
fi

# 2. z.ai API Key (GLM-4.7)
echo "🤖 2. z.ai API Key"
echo "------------------"
echo "API key para el modelo GLM-4.7 (proveedor z.ai)"
echo ""
put_secret "ZAI_API_KEY" "Tu API key de z.ai para GLM-4.7"

# 3. Cloudflare Access
echo "🔒 3. Cloudflare Access"
echo "----------------------"
echo "Configuración para proteger el Admin UI (/_admin/)"
echo ""
echo "Team Domain: Ejemplo: tu-equipo.cloudflareaccess.com"
put_secret "CF_ACCESS_TEAM_DOMAIN" "Tu Cloudflare Access team domain"
echo ""
echo "Application Audience (AUD): Ejemplo: abcd1234-team-aud"
put_secret "CF_ACCESS_AUD" "Tu Cloudflare Access application AUD"

# 4. Cloudflare Account ID
echo "☁️  4. Cloudflare Account ID"
echo "---------------------------"
put_secret "CF_ACCOUNT_ID" "Tu Cloudflare Account ID (de Dashboard)"

# 5. R2 Storage
echo "📦 5. R2 Storage (Persistencia)"
echo "------------------------------"
echo "Configuración de R2 para persistencia de datos."
echo "Si aún no has creado el bucket R2, crea uno llamado 'moltbot-cosmo-data'"
echo ""
read -p "¿Ya tienes configurado R2? (Y/n): " has_r2

if [ "$has_r2" != "n" ] && [ "$has_r2" != "N" ]; then
    put_secret "R2_ACCESS_KEY_ID" "Tu R2 Access Key ID"
    put_secret "R2_SECRET_ACCESS_KEY" "Tu R2 Secret Access Key"
else
    echo "  ⏭ Omitido (configura después de crear el bucket R2)"
fi

# 6. Telegram Bot Token
echo "📱 6. Telegram Bot Token"
echo "-----------------------"
put_secret "TELEGRAM_BOT_TOKEN" "Tu Telegram bot token"

# 7. Telegram DM Policy
echo "💬 7. Telegram DM Policy"
echo "-----------------------"
echo "Política de DM: 'pairing' (solo usuarios emparejados)"
echo "pairing" | wrangler secret put TELEGRAM_DM_POLICY
echo -e "${GREEN}✓${NC} TELEGRAM_DM_POLICY configurado: pairing"
echo ""

# 8. CDP Secret (para browser automation)
echo "🌐 8. CDP Secret (Browser Automation)"
echo "------------------------------------"
echo "Secreto compartido para autenticación del endpoint CDP."
echo "Si no tienes uno, se generará automáticamente."
echo ""
read -p "¿Tienes un CDP_SECRET existente? (y/N): " has_cdp

if [ "$has_cdp" = "y" ] || [ "$has_cdp" = "Y" ]; then
    put_secret "CDP_SECRET" "Tu CDP secret existente"
else
    # Generar secreto aleatorio
    CDP_SECRET=$(openssl rand -base64 48 | tr -d '=+/' | head -c 48)
    echo "Generando nuevo secreto: $CDP_SECRET"
    echo "$CDP_SECRET" | wrangler secret put CDP_SECRET
    echo ""
    echo -e "${GREEN}✓${NC} CDP_SECRET generado y configurado"
    echo ""
fi

# 9. Gmail API (opcional, para redinfor-job-scraper)
echo "📧 9. Gmail API (Opcional)"
echo "------------------------"
echo "Configuración para Gmail API directa (skill redinfor-job-scraper)"
echo "Necesitas un Google Cloud Project con service account configurado."
echo ""
read -p "¿Quieres configurar Gmail API ahora? (y/N): " config_gmail

if [ "$config_gmail" = "y" ] || [ "$config_gmail" = "Y" ]; then
    put_secret "GMAIL_CLIENT_EMAIL" "Email del service account (ej: moltbot-cosmo@project-id.iam.gserviceaccount.com)"
    put_secret "GMAIL_PRIVATE_KEY" "Private key del service account (completo, incluyendo BEGIN/END PRIVATE KEY)"
else
    echo "  ⏭ Omitido (puedes configurarlo después)"
fi

# Resumen
echo ""
echo "✅ Configuración completada"
echo "=========================="
echo ""
echo "Secrets configurados:"
wrangler secret list
echo ""
echo "📝 Notas importantes:"
echo ""
echo "1. Si perdiste el MOLTBOT_GATEWAY_TOKEN o CDP_SECRET:"
echo "   - Puedes recuperarlo con: wrangler secret get <NOMBRE>"
echo "   - O regenerarlo con: wrangler secret put <NOMBRE>"
echo ""
echo "2. Para verificar la configuración:"
echo "   - npx wrangler tail    # Ver logs en tiempo real"
echo "   - npx wrangler dev     # Probar localmente"
echo ""
echo "3. Para hacer deploy:"
echo "   - npm run deploy"
echo ""
echo "4. Una vez desplegado, accede a:"
echo "   - https://moltworker-cosmo.workers.dev/_admin/"
echo "   - Usa Cloudflare Access para autenticarte"
echo ""
echo "🎉 ¡Listo para desplegar Moltworker Cosmo!"
echo ""
