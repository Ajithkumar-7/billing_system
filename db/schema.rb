# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_12_01_092304) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "products", force: :cascade do |t|
    t.string "name", null: false
    t.string "product_id", null: false
    t.integer "available_stocks", default: 0, null: false
    t.decimal "price_per_unit", precision: 10, scale: 2, null: false
    t.decimal "tax_percentage", precision: 5, scale: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "purchase_items", force: :cascade do |t|
    t.bigint "purchase_id", null: false
    t.bigint "product_id", null: false
    t.integer "quantity", null: false
    t.decimal "unit_price", precision: 10, scale: 2, null: false
    t.decimal "tax_percent", precision: 5, scale: 2, null: false
    t.decimal "total_price", precision: 10, scale: 2, null: false
    t.decimal "total_tax", precision: 10, scale: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_purchase_items_on_product_id"
    t.index ["purchase_id"], name: "index_purchase_items_on_purchase_id"
  end

  create_table "purchases", force: :cascade do |t|
    t.string "customer_email", null: false
    t.decimal "subtotal", precision: 10, scale: 2, null: false
    t.decimal "tax_total", precision: 10, scale: 2, null: false
    t.decimal "grand_total", precision: 10, scale: 2, null: false
    t.decimal "paid_amount", precision: 10, scale: 2, null: false
    t.decimal "balance_amount", precision: 10, scale: 2, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "den_500", default: 0
    t.integer "den_200", default: 0
    t.integer "den_100", default: 0
    t.integer "den_50", default: 0
    t.integer "den_20", default: 0
    t.integer "den_10", default: 0
    t.integer "den_5", default: 0
    t.integer "den_2", default: 0
    t.integer "den_1", default: 0
  end

  add_foreign_key "purchase_items", "products"
  add_foreign_key "purchase_items", "purchases"
end
