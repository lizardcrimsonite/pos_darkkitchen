class AddFieldsToOrderItems < ActiveRecord::Migration[8.1]
  def change
    add_column :order_items, :name, :string
    # quantity ya existe, no la agregamos
  end
end
