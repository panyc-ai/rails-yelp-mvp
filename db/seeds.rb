# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# 1. Clean the database 
  puts "Cleaning database..."
  Restaurant.destroy_all

  # 2. Create the instances 🏗️
  puts "Creating restaurants..."
  Restaurant.create!(name: "Dishoom", address: "7 Boundary St, London E2 7JE", phone_number: "+44 20 1234 5678", category: "french")
  puts "Created Dishoom"

  Restaurant.create!(name: "Pizza East", address: "56A Shoreditch High St, London E1 6PQ", phone_number: "+44 20 2345 6789", category: "italian")
  puts "Created Pizza East"

  Restaurant.create!(name: "Sakura", address: "123 Friedrichstraße, Berlin", phone_number: "+49 30 12345678", category: "japanese")
  puts "Created Sakura"

  Restaurant.create!(name: "Golden Dragon", address: "78 Main St, London", phone_number: "+44 20 3456 7890", category: "chinese")
  puts "Created Golden Dragon"

  Restaurant.create!(name: "Brussels Express", address: "45 Rue du Marché, Brussels", phone_number: "+32 2 123 45 67", category: "belgian")
  puts "Created Brussels Express"

  # 3. Display a message
  puts "Finished! Created #{Restaurant.count} restaurants."
