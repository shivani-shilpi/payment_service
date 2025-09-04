class CreatePayments < ActiveRecord::Migration[8.0]
  def change
    create_table :payments do |t|
      t.string :order_id
      t.decimal :amount
      t.string :status
      t.string :provider
      t.string :transaction_id

      t.timestamps
    end
  end
end
