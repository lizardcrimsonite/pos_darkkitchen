class CreateOrderItems < ActiveRecord::Migration[8.1]
  def change
    create_table :order_items do |t|
      t.references :order, null: false, foreign_key: true
      t.string :name        # <--- esta línea es clave
      t.integer :quantity
      t.integer :price

      t.timestamps
    end
  end
end
