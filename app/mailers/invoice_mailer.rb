class InvoiceMailer < ApplicationMailer
  default from: 'shop@example.com'

  def send_invoice
    @purchase = params[:purchase]
    @total_amount = params[:total]
    @balance = params[:balance]
    mail(to: @purchase.customer_email, subject: "Your Invoice")
  end
end