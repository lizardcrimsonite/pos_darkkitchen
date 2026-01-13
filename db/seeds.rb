admin = Role.create(name: "Admin")
cashier = Role.create(name: "Caja")
kitchen = Role.create(name: "Cocina")
driver = Role.create(name: "Repartidor")

User.create!(
  name: "Administrador",
  email: "admin@pos.cl",
  password: "123456",
  password_confirmation: "123456",
  role: admin
)

Category.create(name: "Hamburguesas")
Category.create(name: "Papas")
Category.create(name: "Bebidas")
