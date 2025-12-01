class PurchasesController < ApplicationController
  before_action :set_products, only: [:new, :create]

  def new
    @purchase = Purchase.new
    @purchase.purchase_items.build if @purchase.purchase_items.blank?
  end

  def create
    @purchase = Purchase.new(purchase_params)

    subtotal = 0
    tax_total = 0

    @purchase.purchase_items.each do |item|
      product = Product.find(item.product_id)
      
      item.unit_price = product.price_per_unit
      item.tax_percent = product.tax_percentage
      item.total_price = product.price_per_unit * item.quantity
      item.total_tax = item.total_price * (product.tax_percentage / 100.0)

      subtotal += item.total_price
      tax_total += item.total_tax
    end

    @purchase.subtotal = subtotal
    @purchase.tax_total = tax_total
    @purchase.grand_total = subtotal + tax_total
    @purchase.paid_amount = @purchase.paid_amount.to_f
    @purchase.balance_amount = @purchase.paid_amount - @purchase.grand_total.floor


    if @purchase.save
      @purchase.purchase_items.each do |item|
        product = item.product
        next unless product
        product.update(available_stocks: product.available_stocks - item.quantity)
      end
      InvoiceMailer.with( purchase: @purchase, total: @purchase.grand_total, balance: @purchase.balance_amount).send_invoice.deliver_later  
      redirect_to @purchase, notice: "Bill generated successfully!"
    else
      render :new
    end
  end

  def show
    @purchase = Purchase.find(params[:id])
  end

  def index
    @purchases = Purchase.includes(:purchase_items).where(customer_email: params[:customer_email]).order(created_at: :desc)
  end

  private

  def purchase_params
    params.require(:purchase).permit(:customer_email, :paid_amount, :den_2000, :den_500, :den_200, :den_100, :den_50, :den_20, :den_10, :den_5, :den_2, :den_1, purchase_items_attributes: [:id, :product_id, :quantity, :_destroy])
  end

  def set_products
    @products = Product.where("available_stocks > 0")
  end
end
