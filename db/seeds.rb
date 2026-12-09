# Creates a local admin account for development (idempotent).
# Override the defaults with ADMIN_EMAIL / ADMIN_PASSWORD.
return if Rails.env.production?

User.find_or_create_by!(email: ENV.fetch("ADMIN_EMAIL", "admin@example.com")) do |user|
  user.username = "admin"
  user.password = ENV.fetch("ADMIN_PASSWORD", "password123")
  user.admin = true
end
