class AddDenominationsToPurchases < ActiveRecord::Migration[8.0]
  def change
    add_column :purchases, :den_500,  :integer, default: 0
    add_column :purchases, :den_200,  :integer, default: 0
    add_column :purchases, :den_100,  :integer, default: 0
    add_column :purchases, :den_50,   :integer, default: 0
    add_column :purchases, :den_20,   :integer, default: 0
    add_column :purchases, :den_10,   :integer, default: 0
    add_column :purchases, :den_5,    :integer, default: 0
    add_column :purchases, :den_2,    :integer, default: 0
    add_column :purchases, :den_1,    :integer, default: 0
  end
end
