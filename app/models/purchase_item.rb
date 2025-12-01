class PurchaseItem < ApplicationRecord
    belongs_to :purchase
    belongs_to :product

    validates :quantity, numericality: { greater_than: 0 }
    validates :unit_price, :tax_percent, :total_price, :total_tax, numericality: true
end
