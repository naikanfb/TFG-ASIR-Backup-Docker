#!/bin/bash
set -e

echo "=========================================="
echo "TFG ASIR - Servicio de Backup Iniciado"
echo "=========================================="
echo "Fecha: $(date)"
echo "Host MySQL: ${MYSQL_HOST}"
echo "Base de Datos: ${MYSQL_DATABASE}"
echo "Intervalo de Backup: ${BACKUP_INTERVAL}"
echo "Retención: ${RETENTION_DAYS} días"
echo "=========================================="

# Esperar a que MySQL esté listo
echo "Esperando a que MySQL esté disponible..."
until mysql -h"${MYSQL_HOST}" -u"${MYSQL_USER}" -p"${MYSQL_PASSWORD}" -e "SELECT 1" > /dev/null 2>&1; do
    echo "MySQL no disponible aún, reintentando en 5 segundos..."
    sleep 5
done
echo "✓ MySQL está disponible"

# Ejecutar un backup inicial inmediatamente
echo "Ejecutando backup inicial..."
/scripts/backup.sh

# Iniciar cron en primer plano
echo "Iniciando servicio cron..."
crond -f -l 2
