#!/bin/bash
# Migración one-time desde Linode a R2
# Ejecutar ESTE SCRIPT en Linode después del primer deploy

set -e

echo "🚀 Migrando data desde Linode a R2..."
echo "Origen: /home/cosmo/clawd/"
echo "Destino: s3://moltbot-cosmo-data/"

# Verificar que AWS CLI está instalado
if ! command -v aws &> /dev/null; then
    echo "❌ AWS CLI no encontrado. Instala con:"
    echo "   apt install awscli"
    exit 1
fi

# Verificar variables de entorno
if [ -z "$R2_ACCESS_KEY_ID" ] || [ -z "$R2_SECRET_ACCESS_KEY" ] || [ -z "$CF_ACCOUNT_ID" ]; then
    echo "❌ Faltan variables de entorno:"
    echo "   R2_ACCESS_KEY_ID"
    echo "   R2_SECRET_ACCESS_KEY"
    echo "   CF_ACCOUNT_ID"
    exit 1
fi

# Configurar AWS CLI para R2
export AWS_ACCESS_KEY_ID=$R2_ACCESS_KEY_ID
export AWS_SECRET_ACCESS_KEY=$R2_SECRET_ACCESS_KEY
export AWS_ENDPOINT=https://$CF_ACCOUNT_ID.r2.cloudflarestorage.com

# Subir data a R2
echo "📦 Subiendo data a R2..."
aws s3 sync /home/cosmo/clawd/ \
  s3://moltbot-cosmo-data/ \
  --endpoint-url "$AWS_ENDPOINT" \
  --exclude "*.git/*" \
  --exclude "node_modules/*" \
  --exclude ".cache/*" \
  --exclude "*.log"

# Crear timestamp de migración
echo "$(date -Iseconds)" > /tmp/migration-timestamp.txt
aws s3 cp /tmp/migration-timestamp.txt \
  s3://moltbot-cosmo-data/.migration-complete \
  --endpoint-url "$AWS_ENDPOINT"

echo "✅ Migración completa!"
echo ""
echo "📋 Próximos pasos:"
echo "1. Ve al Admin UI de Moltworker: https://moltworker-cosmo.workers.dev/_admin/"
echo "2. Click en 'Restart Gateway'"
echo "3. El container restaurará data desde R2"
echo "4. Cosmo estará operativo con toda tu data"
