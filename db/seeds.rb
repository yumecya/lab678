# Очищаем базу данных
User.destroy_all

puts "Создание тестовых пользователей..."

users = [
  {
    email: 'user@example.com',
    password: 'password123',
    role: :user
  },
  {
    email: 'user2@example.com',
    password: 'password123',
    role: :user
  },
  {
    email: 'super@example.com',
    password: 'password123',
    role: :superuser
  },
  {
    email: 'admin@example.com',
    password: 'password123',
    role: :admin
  }
]

users.each do |user_data|
  user = User.new(user_data)
  user.password_confirmation = user_data[:password] # Устанавливаем подтверждение
  user.save!
  puts "Создан: #{user.email} (роль: #{user.role})"
end

puts "\nГотово!"