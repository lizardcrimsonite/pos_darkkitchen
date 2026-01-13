class ChangeStatusToIntegerInOrders < ActiveRecord::Migration[8.1]
  def up
    # Primero actualizamos los valores existentes a números
    execute <<-SQL
      UPDATE orders SET status = '0' WHERE status = 'pending';
      UPDATE orders SET status = '1' WHERE status = 'preparing';
      UPDATE orders SET status = '2' WHERE status = 'ready';
      UPDATE orders SET status = '3' WHERE status = 'delivered';
      UPDATE orders SET status = '4' WHERE status = 'cancelled';
    SQL

    # Luego cambiamos el tipo de la columna a integer
    execute <<-SQL
      ALTER TABLE orders
      ALTER COLUMN status TYPE integer USING status::integer,
      ALTER COLUMN status SET DEFAULT 0;
    SQL
  end

  def down
    # Opcional: vuelve a los valores de texto si haces rollback
    change_column :orders, :status, :string, default: "pending"
  end
end
