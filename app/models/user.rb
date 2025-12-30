class User < ApplicationRecord
  has_secure_password
  
  enum :role, { user: 0, superuser: 1, admin: 2 }, default: :user
  
  validates :email, 
    presence: true, 
    uniqueness: true,
    format: { with: URI::MailTo::EMAIL_REGEXP }
    
  validates :password, 
    length: { minimum: 6 },
    if: -> { new_record? || !password.nil? }
end