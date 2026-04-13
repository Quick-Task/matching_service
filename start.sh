#!/bin/bash

echo " Esperando SQL Server..."

# esperar a que el puerto esté listo
until nc -z sqlserver 1433; do
  sleep 2
done

echo " SQL Server listo"

echo " Creando base de datos..."
bundle exec rails db:create || true

echo " Migrando..."
bundle exec rails db:migrate

echo " Iniciando Rails..."
bundle exec rails s -b 0.0.0.0