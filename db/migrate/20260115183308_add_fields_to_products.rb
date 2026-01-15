class AddFieldsToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :description, :text
    add_column :products, :available, :boolean
    add_column :products, :cost, :decimal
    add_column :products, :stock, :integer
    add_column :products, :sku, :string
    add_column :products, :image_url, :string
  end
end
