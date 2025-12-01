class CreatePurchases < ActiveRecord::Migration[8.0]
  def change
    create_table :purchases do |t|
      t.string  :customer_email, null: false
      t.decimal :subtotal, precision: 10, scale: 2, null: false
      t.decimal :tax_total, precision: 10, scale: 2, null: false
      t.decimal :grand_total, precision: 10, scale: 2, null: false
      t.decimal :paid_amount, precision: 10, scale: 2, null: false
      t.decimal :balance_amount, precision: 10, scale: 2, null: false
      t.timestamps
    end
  end
end
