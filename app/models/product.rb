class Product < ApplicationRecord
  validates :name, presence: true
  validates :product_id, presence: true, uniqueness: true
  validates :available_stocks, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :price_per_unit, presence: true, numericality: { greater_than: 0 }
  validates :tax_percentage, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
