# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Crear usuarios de prueba
puts "🌱 Creando usuarios de prueba..."

users_data = [
  { name: "Juan Pérez", email: "juan@example.com", password: "password123" },
  { name: "María García", email: "maria@example.com", password: "password123" },
  { name: "Carlos López", email: "carlos@example.com", password: "password123" },
  { name: "Ana Martínez", email: "ana@example.com", password: "password123" }
]

users_data.each do |user_data|
  user = Infrastructure::Persistence::UserModel.find_or_create_by(email: user_data[:email]) do |u|
    u.name = user_data[:name]
    u.password_digest = BCrypt::Password.create(user_data[:password])
  end
  puts "✓ Usuario creado: #{user.name} (#{user.email})"
end

puts "✅ Seed completado!"
puts "\nUsers en la BD:"
Infrastructure::Persistence::UserModel.all.each do |user|
  puts "  - ID: #{user.id}, Name: #{user.name}, Email: #{user.email}"
end

#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
