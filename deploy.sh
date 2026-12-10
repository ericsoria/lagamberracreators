#!/bin/bash

set -e

cd /var/www/lagamberracreators

echo "Descargando cambios..."
git pull --ff-only

echo "Deteniendo PM2..."
pm2 stop lagamberra-landing

echo "Instalando dependencias..."
npm ci

echo "Limpiando compilacion anterior..."
rm -rf .nuxt .output

echo "Compilando Nuxt..."
npm run build

echo "Reiniciando aplicacion..."
pm2 restart lagamberra-landing --update-env

pm2 save

echo "Despliegue completado!"