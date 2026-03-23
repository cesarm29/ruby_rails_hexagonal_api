# frozen_string_literal: true

# Cargar la estructura de arquitectura hexagonal
# Domain, Ports y Application se cargan primero (sin dependencias de Rails)
begin
  Rails.root.glob("app/domain/**/*.rb").each { |file| require file }
  Rails.root.glob("app/ports/**/*.rb").each { |file| require file }
  Rails.root.glob("app/application/**/*.rb").each { |file| require file }
rescue LoadError => e
  puts "Warning: Failed to load hexagonal layers early: #{e.message}"
end

# Infrastructure y Entry Points después (dependen de ActiveRecord y ApplicationController)
Rails.application.config.after_initialize do
  begin
    Rails.root.glob("app/infrastructure/**/*.rb").each { |file| require file unless file.to_s.include?('user_model') }
    require Rails.root.join("app/infrastructure/persistence/user_model.rb").to_s
    Rails.root.glob("app/infrastructure/**/*.rb").each { |file| require file }
    Rails.root.glob("app/entry_points/**/*.rb").each { |file| require file }
  rescue LoadError => e
    puts "Warning: Failed to load hexagonal layers late: #{e.message}"
  end
end

