class CreateProteins < ActiveRecord::Migration[8.1]
  def change
    create_table :proteins do |t|
      t.string :name

      t.timestamps
    end
  end
end
