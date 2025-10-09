FactoryBot.define do
  factory :user do
    first_name { Faker::Name.first_name }
    email_address { Faker::Internet.email }
    password { BCrypt::Password.create('password') }
  end
end
