# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Product.create!([
  { name: "Milk", product_id: "P1001", available_stocks: 100, price_per_unit: 50.0, tax_percentage: 5 },
  { name: "Bread", product_id: "P1002", available_stocks: 80, price_per_unit: 30.0, tax_percentage: 5 },
  { name: "Rice 1kg", product_id: "P1003", available_stocks: 120, price_per_unit: 70.0, tax_percentage: 5 },
  { name: "Sugar 1kg", product_id: "P1004", available_stocks: 150, price_per_unit: 45.0, tax_percentage: 5 },
  { name: "Wheat Flour 1kg", product_id: "P1005", available_stocks: 200, price_per_unit: 55.0, tax_percentage: 5 },
  { name: "Cooking Oil 1L", product_id: "P1006", available_stocks: 90,  price_per_unit: 140.0, tax_percentage: 12 },
  { name: "Shampoo Bottle 200ml", product_id: "P1007", available_stocks: 60,  price_per_unit: 120.0, tax_percentage: 18 },
  { name: "Soap Bar", product_id: "P1008", available_stocks: 300, price_per_unit: 25.0,  tax_percentage: 18 },
  { name: "Toothpaste 100g", product_id: "P1009", available_stocks: 110, price_per_unit: 65.0,  tax_percentage: 12 },
  { name: "Detergent Powder 1kg",product_id: "P1010", available_stocks: 130, price_per_unit: 85.0,  tax_percentage: 18 },
  { name: "Eggs (12 pack)", product_id: "P1011", available_stocks: 75,  price_per_unit: 60.0,  tax_percentage: 0 },
  { name: "Tea Powder 250g", product_id: "P1012", available_stocks: 95,  price_per_unit: 150.0, tax_percentage: 5 },
  { name: "Coffee Powder 200g", product_id: "P1013", available_stocks: 40,  price_per_unit: 220.0, tax_percentage: 18 }
])


