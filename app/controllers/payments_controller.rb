class PaymentsController < ApplicationController
  def create
    payment = Payment.new(payment_params.merge(status: "pending"))

    if payment.save
      provider_response = FakePaymentProvider.charge(payment.amount)

      payment.update(
        status: provider_response[:status],
        transaction_id: provider_response[:transaction_id]
      )

      render json: payment, status: :created
    else
      render json: { errors: payment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    payment = Payment.find(params[:id])
    render json: payment
  end

  private

  def payment_params
    params.require(:payment).permit(:order_id, :amount, :provider)
  end
end
