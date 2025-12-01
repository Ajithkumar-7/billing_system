class Purchase < ApplicationRecord
    has_many :purchase_items, dependent: :destroy

    validates :customer_email, presence: true
    validates :subtotal, :tax_total, :grand_total, :paid_amount, :balance_amount, presence: true, numericality: true

    accepts_nested_attributes_for :purchase_items, allow_destroy: true, reject_if: :all_blank

    def calculate_change
        amount = balance_amount.to_i.abs
        result = {}

        denominations = {
            500  => den_500,
            200  => den_200,
            100  => den_100,
            50   => den_50,
            20   => den_20,
            10   => den_10,
            5    => den_5,
            2    => den_2,
            1    => den_1
        }

        denominations.each do |value, available|
            next if available.to_i <= 0
            needed = amount / value
            used = [needed, available].min
            result[value] = used if used > 0
            amount -= used * value
        end

        result
    end
end
