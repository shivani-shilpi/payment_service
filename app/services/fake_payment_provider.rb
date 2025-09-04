# app/services/fake_payment_provider.rb
class FakePaymentProvider
  def charge(amount:, currency: "USD", customer_id:)
    if amount > 0
      { status: "success", transaction_id: SecureRandom.uuid }
    else
      { status: "failed", error: "Invalid amount" }
    end
  end
end