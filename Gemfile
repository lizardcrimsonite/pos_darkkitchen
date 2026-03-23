source "https://rubygems.org"

ruby "3.3.10"

gem "rails", "~> 8.1.1"

# Base de datos
gem "pg", "~> 1.5"

# Servidor web
gem "puma", ">= 5.0"

# Autenticación
gem "bcrypt", "~> 3.1.22"
gem "jwt"

# Procesamiento de imágenes (si luego usas productos con fotos)
gem "image_processing", "~> 1.2"

# CORS para Angular
gem "rack-cors"

# Soporte Windows
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Rendimiento
gem "bootsnap", require: false

# Rails 8 cache/queue/cable
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Docker deploy (opcional)
gem "kamal", require: false
gem "thruster", require: false

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "brakeman", require: false
  gem "bundler-audit", require: false
  gem "rubocop-rails-omakase", require: false
end
