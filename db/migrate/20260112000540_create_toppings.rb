class CreateToppings < ActiveRecord::Migration[8.1]
  def change
    create_table :toppings do |t|
      t.string :name

      t.timestamps
    end
  end
end
