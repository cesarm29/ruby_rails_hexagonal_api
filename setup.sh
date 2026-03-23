#!/bin/bash
# Setup script para el proyecto

echo "🚀 Setup de Hexagonal API"

# 1. Instalar gemas
echo "📦 Instalando dependencias..."
bundle install

# 2. Crear base de datos
echo "🗄️  Creando base de datos..."
rails db:create

# 3. Ejecutar migraciones
echo "📝 Ejecutando migraciones..."
rails db:migrate

echo "✅ Setup completado!"
echo "🎯 Inicia el servidor con: rails s"
